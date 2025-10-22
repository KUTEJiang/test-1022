# Changelog

All notable changes to the Photo Upload Download System extension will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.0.0] - 2025-10-22

### Added
- Initial release of Photo Upload Download System
- Photo Storage table (50100) for storing photos and metadata
- Photo Storage List page (50100) for viewing all photos
- Photo Storage Card page (50101) for detailed photo management
- Photo Management codeunit (50100) with comprehensive photo operations
- Upload photo from file system functionality
- Download photo to file system functionality
- Camera integration for capturing photos on mobile devices
- Base64 import/export for API integration
- Reference management to link photos with Items, Customers, Vendors, Employees
- Item Card extension with photo management actions
- Customer Card extension with photo management actions
- Vendor Card extension with photo management actions
- Permission set (50100) for photo management access control
- Automatic tracking of upload date/time and user
- File size tracking
- Photo preview on card page
- Confirmation dialogs for destructive operations

### Features
- **Multi-format Support**: JPEG, PNG, GIF, BMP
- **MediaSet Storage**: Efficient storage using Business Central's native media types
- **Reference Linking**: Associate photos with business entities
- **User Tracking**: Automatic capture of user ID and timestamp
- **API Ready**: Base64 methods for web service integration
- **Mobile Ready**: Camera integration for on-the-go photo capture

### Security
- Proper data classification on all fields
- User authentication tracking
- Permission set for access control
- Confirmation dialogs for delete operations

### Documentation
- Comprehensive README with usage examples
- Code comments on key functions
- Integration examples for extending other pages
- API integration guide

### Configuration
- Object ID range: 50100-50149
- Compatible with BC 19.0+
- Runtime version 9.0
- NoImplicitWith feature enabled

## [Unreleased]

### Planned Features
- Bulk photo upload
- Photo compression options
- Photo annotations and markup
- Photo galleries with thumbnails
- Photo versioning
- Advanced search and filtering
- Photo categories and tags
- Photo approval workflow
- Integration with document management
- Automated photo archival
- Photo quality validation
- OCR integration for photo text extraction
