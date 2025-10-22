# Photo Upload Download System for Dynamics 365 Business Central

A comprehensive AL extension that provides photo management capabilities including upload, download, camera capture, and storage for Dynamics 365 Business Central.

## Features

- **Photo Upload**: Upload photos from local file system
- **Photo Download**: Download stored photos to local file system
- **Camera Integration**: Capture photos directly using device camera
- **Photo Storage**: Store photos with metadata and reference linking
- **Base64 Support**: Import/Export photos as Base64 encoded strings for API integration
- **Reference Management**: Link photos to different entity types (Items, Customers, Vendors, Employees, etc.)

## Components

### Table: Photo Storage (50100)
Stores photo data and metadata including:
- Entry Number (auto-increment)
- Reference Type and Number (for linking to other entities)
- Photo (MediaSet data type)
- Description
- File Name
- Upload Date/Time
- Uploaded By (User ID)
- File Size

### Pages

#### Photo Storage List (50100)
- List page displaying all stored photos
- Actions: Upload, Download, View, Delete

#### Photo Storage Card (50101)
- Card page for detailed photo view and management
- Photo preview field
- Actions: Upload, Download, Clear Photo, Take Photo

### Codeunit: Photo Management (50100)

Provides comprehensive photo management functions:

#### Public Methods

- `UploadPhoto(var PhotoStorage: Record "Photo Storage")` - Upload photo from file system
- `DownloadPhoto(var PhotoStorage: Record "Photo Storage")` - Download photo to file system
- `ClearPhoto(var PhotoStorage: Record "Photo Storage")` - Clear photo from record
- `TakePhoto(var PhotoStorage: Record "Photo Storage")` - Capture photo using device camera
- `UploadPhotoForReference(ReferenceType: Option; ReferenceNo: Code[20]; Description: Text[100])` - Upload photo linked to specific reference
- `GetPhotosForReference(ReferenceType: Option; ReferenceNo: Code[20]): Integer` - Count photos for reference
- `DeletePhotosForReference(ReferenceType: Option; ReferenceNo: Code[20])` - Delete all photos for reference
- `ImportPhotoFromBase64(var PhotoStorage: Record "Photo Storage"; Base64Text: Text; FileName: Text)` - Import from Base64
- `ExportPhotoToBase64(var PhotoStorage: Record "Photo Storage"): Text` - Export to Base64

## Installation

1. Open the project in Visual Studio Code with AL Language extension
2. Configure your launch.json with Business Central server details
3. Press F5 to compile and publish the extension
4. The extension will be available in your Business Central environment

## Usage Examples

### Standalone Photo Management
Navigate to "Photo Storage" page from the search to manage photos independently.

### Integration with Existing Tables

To add photo functionality to existing pages (e.g., Item Card), create a page extension:

```al
pageextension 50102 "Item Card Photo Ext" extends "Item Card"
{
    actions
    {
        addlast(processing)
        {
            action(ManagePhotos)
            {
                ApplicationArea = All;
                Caption = 'Manage Photos';
                Image = Picture;
                
                trigger OnAction()
                var
                    PhotoStorage: Record "Photo Storage";
                    PhotoMgmt: Codeunit "Photo Management";
                begin
                    PhotoStorage.SetRange("Reference Type", PhotoStorage."Reference Type"::Item);
                    PhotoStorage.SetRange("Reference No.", Rec."No.");
                    Page.Run(Page::"Photo Storage List", PhotoStorage);
                end;
            }
        }
    }
}
```

### API Integration

Use Base64 methods for web service integration:

```al
// Import photo from API
PhotoMgmt.ImportPhotoFromBase64(PhotoStorage, Base64String, 'photo.jpg');

// Export photo to API
Base64String := PhotoMgmt.ExportPhotoToBase64(PhotoStorage);
```

## Configuration

### Object ID Ranges
- Tables: 50100-50149
- Pages: 50100-50149
- Codeunits: 50100-50149

Update the `app.json` file to match your organization's ID ranges.

### Supported Image Formats
- JPEG (.jpg, .jpeg)
- PNG (.png)
- GIF (.gif)
- BMP (.bmp)

## Requirements

- Business Central version 19.0 or later
- AL Language extension for Visual Studio Code
- Camera access for device photo capture (mobile devices)

## Security

- Photos are stored in the database with proper data classification
- User ID is automatically captured on upload
- Upload date/time is automatically recorded
- Confirmation dialogs for destructive operations

## Best Practices

1. **Performance**: Use MediaSet for storing multiple photos per record
2. **Storage**: Consider implementing archival strategy for old photos
3. **Security**: Set appropriate permissions on Photo Storage table
4. **Naming**: Use descriptive file names and descriptions
5. **References**: Always link photos to business entities using Reference Type/No.

## Support

For issues, enhancements, or questions, please contact your system administrator or development team.

## License

See LICENSE file for details.

## Version History

### 1.0.0.0
- Initial release
- Core photo upload/download functionality
- Camera integration
- Base64 import/export
- Reference management
