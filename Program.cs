using Microsoft.AspNetCore.Http.Features;
using Microsoft.AspNetCore.Identity;
using Microsoft.AspNetCore.Localization;
using Microsoft.AspNetCore.StaticFiles;
using Microsoft.EntityFrameworkCore;
using OneTrip.Data;
using OneTrip.Models;
using OneTrip.Services;
using System.Globalization;

var builder = WebApplication.CreateBuilder(args);

// Keep the database inside the project so copying the complete project folder
// also copies the latest accounts, bookings, attendance and management data.
var dataDirectory = Path.Combine(builder.Environment.ContentRootPath, "App_Data");
Directory.CreateDirectory(dataDirectory);
var databasePath = Path.Combine(dataDirectory, "OneTrip.db");
var legacyDatabasePath = Path.Combine(builder.Environment.ContentRootPath, "OneTrip.db");
if (!File.Exists(databasePath) && File.Exists(legacyDatabasePath))
{
    File.Copy(legacyDatabasePath, databasePath);
}
var connectionString = $"Data Source={databasePath};Foreign Keys=True";

builder.Services.AddDbContext<ApplicationDbContext>(options =>
    options.UseSqlite(connectionString));

builder.Services
    .AddIdentity<ApplicationUser, IdentityRole>(options =>
    {
        options.SignIn.RequireConfirmedAccount = false;
        options.User.RequireUniqueEmail = true;
        options.Password.RequiredLength = 6;
        options.Password.RequireDigit = true;
        options.Password.RequireUppercase = true;
        options.Password.RequireLowercase = true;
        options.Password.RequireNonAlphanumeric = false;
        options.Lockout.MaxFailedAccessAttempts = 5;
        options.Lockout.DefaultLockoutTimeSpan = TimeSpan.FromMinutes(5);
    })
    .AddEntityFrameworkStores<ApplicationDbContext>()
    .AddDefaultTokenProviders();

builder.Services.ConfigureApplicationCookie(options =>
{
    options.LoginPath = "/Account/Login";
    options.AccessDeniedPath = "/Account/AccessDenied";
    options.SlidingExpiration = true;
    options.ExpireTimeSpan = TimeSpan.FromHours(8);
});

builder.Services.AddScoped<IFileStorageService, FileStorageService>();
builder.Services.AddScoped<ITravelAiService, LocalTravelAiService>();
builder.Services.AddScoped<IEmployeeActivityService, EmployeeActivityService>();
builder.Services.AddScoped<OneTrip.Helpers.IUserCodeGenerator, OneTrip.Helpers.UserCodeGenerator>();

var supportedCultures = new[] { new CultureInfo("en-US"), new CultureInfo("bn-BD") };
builder.Services.Configure<RequestLocalizationOptions>(options =>
{
    options.DefaultRequestCulture = new RequestCulture("en-US");
    options.SupportedCultures = supportedCultures;
    options.SupportedUICultures = supportedCultures;
    options.RequestCultureProviders = new List<IRequestCultureProvider> { new CookieRequestCultureProvider() };
});

builder.Services.Configure<FormOptions>(options =>
{
    // Keep the request limit slightly above the 10 MB per-image validation limit.
    options.MultipartBodyLengthLimit = 12 * 1024 * 1024;
});

builder.Services.AddControllersWithViews();

var app = builder.Build();

if (!app.Environment.IsDevelopment())
{
    app.UseExceptionHandler("/Home/Error");
}

var staticFileContentTypes = new FileExtensionContentTypeProvider();
staticFileContentTypes.Mappings[".avif"] = "image/avif";
staticFileContentTypes.Mappings[".jfif"] = "image/jpeg";
app.UseStaticFiles(new StaticFileOptions
{
    ContentTypeProvider = staticFileContentTypes
});
app.UseRequestLocalization();
app.UseRouting();
app.UseAuthentication();
app.UseAuthorization();

app.MapControllerRoute(
    name: "areas",
    pattern: "{area:exists}/{controller=Dashboard}/{action=Index}/{id?}");

app.MapControllerRoute(
    name: "default",
    pattern: "{controller=Home}/{action=Index}/{id?}");

using (var scope = app.Services.CreateScope())
{
    var services = scope.ServiceProvider;
    var logger = services.GetRequiredService<ILoggerFactory>().CreateLogger("DatabaseStartup");

    try
    {
        var db = services.GetRequiredService<ApplicationDbContext>();
        await db.Database.EnsureCreatedAsync();

        // EnsureCreated does not add new tables to an existing SQLite database.
        // Create the activity table non-destructively so older project data is preserved.
        await db.Database.ExecuteSqlRawAsync("""
            CREATE TABLE IF NOT EXISTS "EmployeeActivityLogs" (
                "Id" INTEGER NOT NULL CONSTRAINT "PK_EmployeeActivityLogs" PRIMARY KEY AUTOINCREMENT,
                "EmployeeId" TEXT NOT NULL,
                "Category" TEXT NOT NULL,
                "Action" TEXT NOT NULL,
                "Outcome" TEXT NULL,
                "Reference" TEXT NULL,
                "Description" TEXT NULL,
                "CreatedAt" TEXT NOT NULL,
                CONSTRAINT "FK_EmployeeActivityLogs_AspNetUsers_EmployeeId"
                    FOREIGN KEY ("EmployeeId") REFERENCES "AspNetUsers" ("Id") ON DELETE RESTRICT
            );
            """);
        await db.Database.ExecuteSqlRawAsync("""
            CREATE INDEX IF NOT EXISTS "IX_EmployeeActivityLogs_EmployeeId_CreatedAt"
            ON "EmployeeActivityLogs" ("EmployeeId", "CreatedAt");
            """);

        // Upgrade Identity's default non-unique email index when an older local
        // database is imported. The application already blocks duplicates; this
        // database index also protects simultaneous requests.
        var duplicateEmailExists = await db.Users
            .Where(x => x.NormalizedEmail != null)
            .GroupBy(x => x.NormalizedEmail)
            .AnyAsync(group => group.Count() > 1);
        if (!duplicateEmailExists)
        {
            await db.Database.ExecuteSqlRawAsync("""DROP INDEX IF EXISTS "EmailIndex";""");
            await db.Database.ExecuteSqlRawAsync("""
                CREATE UNIQUE INDEX IF NOT EXISTS "EmailIndex"
                ON "AspNetUsers" ("NormalizedEmail");
                """);
        }
        else
        {
            logger.LogWarning("A unique email index was not created because the imported database contains duplicate normalized emails.");
        }

        await SeedData.InitializeAsync(services);
        logger.LogInformation("OneTrip portable database is ready at {DatabasePath}", databasePath);
    }
    catch (Exception exception)
    {
        logger.LogCritical(exception, "OneTrip could not create or seed its portable SQLite database.");
        throw;
    }
}

app.Run();
