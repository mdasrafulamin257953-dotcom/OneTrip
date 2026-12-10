# Revision 4 — Admin and Employee Transport Image Upload

## Fixed

- The transport image button now opens the file chooser reliably.
- A selected image is immediately previewed before the form is submitted.
- The selected filename is shown below the picker.
- An image can also be dragged and dropped into the preview area.
- Invalid file type and file-size messages are shown immediately.
- Admin Route Create/Edit supports new uploads and recent uploaded images.
- Admin Schedule Create/Edit now supports new uploads and recent uploaded images.
- Employee Route Create/Edit supports new uploads and recent uploaded images.
- Employee Schedule Create/Edit now supports new uploads and recent uploaded images.

## Supported formats

JPG, JPEG, JPE, JFIF, PNG, WEBP, GIF, BMP and AVIF.

Maximum file size: 10 MB.

The server checks the extension, MIME type and image file signature. Renaming a non-image file to an image extension will not bypass validation.

## Storage

Uploaded transport images are stored in:

`wwwroot/uploads/routes/`

The saved public path is stored in the Trip `ImagePath` field and is displayed in route/schedule listings and public search results.
