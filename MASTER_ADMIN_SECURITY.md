# Master Admin Security

The project has two administration levels:

1. **MasterAdmin** — the protected owner account.
2. **Admin** — normal administrators.

The Master Admin account uses both a dedicated Identity role and a protected database flag. All user-management actions check these protections on the server; hiding buttons in the interface is not the only protection.

Only a signed-in Master Admin can call the delete action. The action refuses to delete the current account or any account marked as Master Admin. A normal Admin cannot manage another Admin's role or status.
