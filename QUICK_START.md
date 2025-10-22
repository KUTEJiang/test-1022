# Quick Start Guide

Get up and running with the Photo Upload Download System in 5 minutes!

## Prerequisites Checklist
- [ ] Visual Studio Code installed
- [ ] AL Language Extension installed
- [ ] Access to Business Central environment (on-prem or cloud)
- [ ] Developer license

## 5-Minute Setup

### Step 1: Configure (1 minute)

Edit `app.json`:
```json
{
  "id": "YOUR-UNIQUE-GUID",  // Generate new GUID
  "publisher": "Your Company"
}
```

Edit `.vscode/launch.json`:
```json
{
  "server": "http://your-bc-server",
  "serverInstance": "BC210"
}
```

### Step 2: Download Symbols (2 minutes)

```
Ctrl+Shift+P → AL: Download Symbols
```

### Step 3: Deploy (1 minute)

```
Press F5
```

### Step 4: Test (1 minute)

1. Business Central opens automatically
2. Search for "Photo Storage"
3. Click "Upload Photo"
4. Select an image
5. Done! ✅

## Common Use Cases

### Use Case 1: Add Photos to Items

```al
// Code already included in PagExt50102.ItemCardPhotoExt.al
// Just open any Item Card → Click "Upload Photo"
```

### Use Case 2: Take Photo with Camera (Mobile)

```al
// On mobile device:
// Item Card → "Take Photo" → Allow camera → Capture
```

### Use Case 3: API Integration

```javascript
// Upload photo via API
const response = await fetch(API_URL + '/photoStorages', {
  method: 'POST',
  headers: { 'Content-Type': 'application/json' },
  body: JSON.stringify({
    referenceType: 'Item',
    referenceNo: 'ITEM001',
    photoBase64: base64String
  })
});
```

## File Structure

```
test-1022/
├── app.json                          # Extension config
├── Tab50100.PhotoStorage.al          # Main table
├── Pag50100.PhotoStorageList.al      # List page
├── Pag50101.PhotoStorageCard.al      # Card page
├── Pag50105.PhotoStorageAPI.al       # API page
├── Cod50100.PhotoManagement.al       # Business logic
├── PagExt50102.ItemCardPhotoExt.al   # Item extension
├── PagExt50103.CustomerCardPhotoExt.al   # Customer extension
├── PagExt50104.VendorCardPhotoExt.al     # Vendor extension
├── PermSet50100.PhotoManagement.al   # Permissions
├── README.md                         # Full documentation
├── API_INTEGRATION.md               # API guide
├── DEPLOYMENT.md                    # Deployment guide
└── QUICK_START.md                   # This file
```

## Key Methods to Use

```al
// Upload photo for specific item
PhotoMgmt.UploadPhotoForReference(
  PhotoStorage."Reference Type"::Item, 
  'ITEM001', 
  'Product Image'
);

// Get photo count for customer
PhotoCount := PhotoMgmt.GetPhotosForReference(
  PhotoStorage."Reference Type"::Customer,
  'CUST001'
);

// Export photo as Base64
Base64String := PhotoMgmt.ExportPhotoToBase64(PhotoStorage);

// Import photo from Base64
PhotoMgmt.ImportPhotoFromBase64(PhotoStorage, Base64String, 'photo.jpg');
```

## Troubleshooting

**Problem**: Can't find "Photo Storage" page
**Solution**: Make sure extension is installed and permissions assigned

**Problem**: Camera not working
**Solution**: Camera only works on mobile devices with camera access

**Problem**: Upload fails
**Solution**: Check file format (must be JPG, PNG, GIF, or BMP)

## Next Steps

1. ✅ Extension deployed and tested
2. 📖 Read [README.md](README.md) for detailed features
3. 🔌 Check [API_INTEGRATION.md](API_INTEGRATION.md) for API usage
4. 🚀 Review [DEPLOYMENT.md](DEPLOYMENT.md) for production deployment
5. 📝 See [PROJECT_SUMMARY.md](PROJECT_SUMMARY.md) for complete overview

## Support

- **Documentation**: See README.md
- **API Help**: See API_INTEGRATION.md
- **Deployment Issues**: See DEPLOYMENT.md
- **Version History**: See CHANGELOG.md

## Quick Reference

| Action | Location | Shortcut |
|--------|----------|----------|
| Compile | VS Code | Ctrl+Shift+B |
| Deploy | VS Code | F5 |
| Open Photo Storage | BC Search | Type "Photo Storage" |
| Upload Photo | Photo Storage List | Click "Upload Photo" |
| View Photo | Photo Card | Photo field shows preview |
| Download Photo | Photo Card/List | Click "Download Photo" |

## Configuration Summary

| Setting | Default | Location |
|---------|---------|----------|
| Object IDs | 50100-50149 | app.json |
| Runtime | 9.0 | app.json |
| Platform | 1.0.0.0 | app.json |
| BC Version | 19.0+ | app.json |

## That's It!

You now have a fully functional photo management system running in Business Central! 🎉

For advanced features and customization, check out the other documentation files.

Happy coding! 👨‍💻👩‍💻
