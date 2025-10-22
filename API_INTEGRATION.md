# API Integration Guide

This guide explains how to integrate the Photo Upload Download System with external APIs and web services.

## Table of Contents
- [Base64 Photo Import](#base64-photo-import)
- [Base64 Photo Export](#base64-photo-export)
- [REST API Integration](#rest-api-integration)
- [Web Service Examples](#web-service-examples)
- [Error Handling](#error-handling)

## Base64 Photo Import

Import a photo from a Base64-encoded string received from an external API.

### Method Signature
```al
procedure ImportPhotoFromBase64(var PhotoStorage: Record "Photo Storage"; Base64Text: Text; FileName: Text)
```

### Usage Example
```al
procedure ImportPhotoFromAPI(ItemNo: Code[20]; Base64Photo: Text)
var
    PhotoStorage: Record "Photo Storage";
    PhotoMgmt: Codeunit "Photo Management";
begin
    PhotoStorage.Init();
    PhotoStorage."Reference Type" := PhotoStorage."Reference Type"::Item;
    PhotoStorage."Reference No." := ItemNo;
    PhotoStorage.Description := 'Imported from API';
    PhotoStorage.Insert(true);
    
    PhotoMgmt.ImportPhotoFromBase64(PhotoStorage, Base64Photo, 'api_photo.jpg');
end;
```

### Request Format
When receiving from external API:
```json
{
    "itemNo": "ITEM001",
    "photo": "iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNk+M9QDwADhgGAWjR9awAAAABJRU5ErkJggg==",
    "fileName": "product_image.png",
    "description": "Product photo"
}
```

## Base64 Photo Export

Export a photo as a Base64-encoded string to send to external APIs.

### Method Signature
```al
procedure ExportPhotoToBase64(var PhotoStorage: Record "Photo Storage"): Text
```

### Usage Example
```al
procedure ExportPhotoToAPI(EntryNo: Integer): Text
var
    PhotoStorage: Record "Photo Storage";
    PhotoMgmt: Codeunit "Photo Management";
    Base64Photo: Text;
begin
    if PhotoStorage.Get(EntryNo) then begin
        Base64Photo := PhotoMgmt.ExportPhotoToBase64(PhotoStorage);
        exit(Base64Photo);
    end;
end;
```

### Response Format
When sending to external API:
```json
{
    "entryNo": 1,
    "referenceType": "Item",
    "referenceNo": "ITEM001",
    "fileName": "product_image.jpg",
    "uploadDate": "2025-10-22T10:30:00Z",
    "uploadedBy": "ADMIN",
    "photo": "iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNk+M9QDwADhgGAWjR9awAAAABJRU5ErkJggg=="
}
```

## REST API Integration

### Creating a Page API

Create a custom API page to expose photo management functionality:

```al
page 50105 "Photo Storage API"
{
    PageType = API;
    APIPublisher = 'yourcompany';
    APIGroup = 'photo';
    APIVersion = 'v1.0';
    EntityName = 'photoStorage';
    EntitySetName = 'photoStorages';
    SourceTable = "Photo Storage";
    DelayedInsert = true;
    ODataKeyFields = "Entry No.";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(entryNo; Rec."Entry No.")
                {
                    Caption = 'Entry No.';
                }
                field(referenceType; Rec."Reference Type")
                {
                    Caption = 'Reference Type';
                }
                field(referenceNo; Rec."Reference No.")
                {
                    Caption = 'Reference No.';
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                }
                field(fileName; Rec."File Name")
                {
                    Caption = 'File Name';
                }
                field(uploadDate; Rec."Upload Date")
                {
                    Caption = 'Upload Date';
                }
                field(uploadedBy; Rec."Uploaded By")
                {
                    Caption = 'Uploaded By';
                }
                field(fileSize; Rec."File Size")
                {
                    Caption = 'File Size';
                }
                field(photoBase64; PhotoBase64)
                {
                    Caption = 'Photo (Base64)';
                }
            }
        }
    }

    var
        PhotoBase64: Text;

    trigger OnAfterGetRecord()
    var
        PhotoMgmt: Codeunit "Photo Management";
    begin
        if Rec.Photo.HasValue then
            PhotoBase64 := PhotoMgmt.ExportPhotoToBase64(Rec)
        else
            PhotoBase64 := '';
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    var
        PhotoMgmt: Codeunit "Photo Management";
    begin
        if PhotoBase64 <> '' then
            PhotoMgmt.ImportPhotoFromBase64(Rec, PhotoBase64, Rec."File Name");
    end;
}
```

### API Endpoints

After publishing, the API will be available at:

**Base URL**: `https://api.businesscentral.dynamics.com/v2.0/{tenant}/Production/api/yourcompany/photo/v1.0`

**Endpoints**:
- GET `/photoStorages` - List all photos
- GET `/photoStorages({entryNo})` - Get specific photo
- POST `/photoStorages` - Create new photo
- PATCH `/photoStorages({entryNo})` - Update photo
- DELETE `/photoStorages({entryNo})` - Delete photo

## Web Service Examples

### Upload Photo via API (JavaScript)

```javascript
async function uploadPhoto(itemNo, photoFile) {
    const base64Photo = await fileToBase64(photoFile);
    
    const response = await fetch(
        'https://api.businesscentral.dynamics.com/v2.0/{tenant}/Production/api/yourcompany/photo/v1.0/photoStorages',
        {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json',
                'Authorization': 'Bearer ' + accessToken
            },
            body: JSON.stringify({
                referenceType: 'Item',
                referenceNo: itemNo,
                fileName: photoFile.name,
                description: 'Uploaded from web',
                photoBase64: base64Photo
            })
        }
    );
    
    return await response.json();
}

function fileToBase64(file) {
    return new Promise((resolve, reject) => {
        const reader = new FileReader();
        reader.readAsDataURL(file);
        reader.onload = () => resolve(reader.result.split(',')[1]);
        reader.onerror = error => reject(error);
    });
}
```

### Download Photo via API (C#)

```csharp
using System;
using System.Net.Http;
using System.Threading.Tasks;

public class PhotoDownloader
{
    private readonly HttpClient _httpClient;
    
    public async Task<byte[]> DownloadPhoto(int entryNo, string accessToken)
    {
        var url = $"https://api.businesscentral.dynamics.com/v2.0/{{tenant}}/Production/api/yourcompany/photo/v1.0/photoStorages({entryNo})";
        
        _httpClient.DefaultRequestHeaders.Add("Authorization", $"Bearer {accessToken}");
        
        var response = await _httpClient.GetAsync(url);
        response.EnsureSuccessStatusCode();
        
        var json = await response.Content.ReadAsStringAsync();
        var photo = Newtonsoft.Json.JsonConvert.DeserializeObject<PhotoResponse>(json);
        
        return Convert.FromBase64String(photo.PhotoBase64);
    }
}

public class PhotoResponse
{
    public int EntryNo { get; set; }
    public string ReferenceType { get; set; }
    public string ReferenceNo { get; set; }
    public string FileName { get; set; }
    public string PhotoBase64 { get; set; }
}
```

### Python Integration

```python
import requests
import base64

class PhotoManager:
    def __init__(self, base_url, access_token):
        self.base_url = base_url
        self.headers = {
            'Authorization': f'Bearer {access_token}',
            'Content-Type': 'application/json'
        }
    
    def upload_photo(self, item_no, photo_path, description=''):
        with open(photo_path, 'rb') as photo_file:
            base64_photo = base64.b64encode(photo_file.read()).decode('utf-8')
        
        data = {
            'referenceType': 'Item',
            'referenceNo': item_no,
            'fileName': photo_path.split('/')[-1],
            'description': description,
            'photoBase64': base64_photo
        }
        
        response = requests.post(
            f'{self.base_url}/photoStorages',
            headers=self.headers,
            json=data
        )
        
        return response.json()
    
    def download_photo(self, entry_no, output_path):
        response = requests.get(
            f'{self.base_url}/photoStorages({entry_no})',
            headers=self.headers
        )
        
        photo_data = response.json()
        photo_bytes = base64.b64decode(photo_data['photoBase64'])
        
        with open(output_path, 'wb') as f:
            f.write(photo_bytes)
```

## Error Handling

### Common Errors

1. **No Photo to Download**
```al
if not PhotoStorage.Photo.HasValue then
    Error('No photo to download.');
```

2. **Invalid Base64 String**
```al
if Base64Text = '' then
    Error('Base64 photo data cannot be empty.');
```

3. **Photo Not Found**
```al
if not PhotoStorage.Get(EntryNo) then
    Error('Photo with Entry No. %1 not found.', EntryNo);
```

### API Error Responses

```json
{
    "error": {
        "code": "PhotoNotFound",
        "message": "Photo with Entry No. 123 not found."
    }
}
```

### Best Practices

1. **Size Limits**: Check Base64 string size before import (BC has text size limitations)
2. **Validation**: Validate file extensions and MIME types
3. **Compression**: Consider compressing images before Base64 encoding
4. **Batch Operations**: Use batch API calls for multiple photos
5. **Error Logging**: Implement comprehensive error logging
6. **Authentication**: Always use OAuth 2.0 for API authentication
7. **Rate Limiting**: Implement rate limiting for API calls

## Performance Considerations

- Large photos can impact performance
- Consider implementing photo size limits
- Use pagination when retrieving multiple photos
- Cache Base64 conversions when possible
- Implement asynchronous processing for bulk operations

## Security

- Always use HTTPS for API calls
- Implement proper authentication and authorization
- Validate file types on upload
- Scan for malicious content
- Implement access control on photo data
- Log all API access for audit purposes
