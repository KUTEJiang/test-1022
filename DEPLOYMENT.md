# Deployment Guide

This guide provides step-by-step instructions for deploying the Photo Upload Download System extension to your Dynamics 365 Business Central environment.

## Prerequisites

1. **Development Environment**
   - Visual Studio Code
   - AL Language Extension for Visual Studio Code
   - Business Central Developer License

2. **Business Central Environment**
   - Business Central version 19.0 or later
   - Appropriate permissions to publish extensions
   - Access to Business Central Administration

3. **System Requirements**
   - .NET Framework 4.8 or later
   - PowerShell 5.1 or later (for automated deployment)

## Deployment Steps

### Step 1: Configure Development Environment

1. Open the project in Visual Studio Code
2. Update the `app.json` file:
   ```json
   {
     "id": "YOUR-UNIQUE-GUID-HERE",
     "name": "Photo Upload Download System",
     "publisher": "Your Company Name",
     "version": "1.0.0.0"
   }
   ```

3. Update object ID ranges if needed (default: 50100-50149)

### Step 2: Configure Launch Settings

Edit `.vscode/launch.json` based on your environment:

#### For On-Premises Deployment:
```json
{
    "name": "Your own server",
    "request": "launch",
    "type": "al",
    "environmentType": "OnPrem",
    "server": "http://your-bc-server",
    "serverInstance": "BC210",
    "authentication": "Windows",
    "startupObjectId": 50100,
    "startupObjectType": "Page"
}
```

#### For Cloud Sandbox:
```json
{
    "name": "Microsoft cloud sandbox",
    "request": "launch",
    "type": "al",
    "environmentType": "Sandbox",
    "environmentName": "YourSandboxName",
    "startupObjectId": 50100,
    "startupObjectType": "Page"
}
```

### Step 3: Download Symbols

1. Press `Ctrl+Shift+P` in VS Code
2. Type "AL: Download Symbols"
3. Wait for symbols to download completely

### Step 4: Compile the Extension

1. Press `Ctrl+Shift+B` to build
2. Check for compilation errors in the Problems panel
3. Fix any errors before proceeding

### Step 5: Publish Extension

#### Option A: Via Visual Studio Code (F5 Deployment)
1. Press `F5` to compile and publish
2. The extension will deploy to the configured environment
3. Business Central will open automatically

#### Option B: Via PowerShell
```powershell
# Set variables
$AppFile = ".\bin\Photo Upload Download System_1.0.0.0.app"
$ServerInstance = "BC210"
$TenantId = "default"

# Publish extension
Publish-NAVApp -ServerInstance $ServerInstance `
                -Path $AppFile `
                -SkipVerification

# Sync extension
Sync-NAVApp -ServerInstance $ServerInstance `
            -Name "Photo Upload Download System" `
            -Version "1.0.0.0" `
            -Tenant $TenantId

# Install extension
Install-NAVApp -ServerInstance $ServerInstance `
               -Name "Photo Upload Download System" `
               -Version "1.0.0.0" `
               -Tenant $TenantId
```

#### Option C: Via Business Central Admin Center (Cloud)
1. Build the extension package (.app file)
2. Navigate to Business Central Admin Center
3. Go to Environment → Apps
4. Upload the .app file
5. Install the extension

### Step 6: Assign Permissions

1. Navigate to **Permission Sets** in Business Central
2. Find "Photo Management" permission set (50100)
3. Assign to appropriate user groups:
   ```
   Users & Permissions → Permission Sets → 
   Assign "Photo Management" to relevant user groups
   ```

4. Alternative: Add to existing permission sets
   ```al
   PermissionSet.AddPermission(Permission::"Photo Storage", PermissionValue::RIMD);
   ```

### Step 7: Verify Installation

1. Search for "Photo Storage" in Business Central
2. Open the Photo Storage List page
3. Test upload functionality
4. Verify all actions work correctly

### Step 8: Configure API (Optional)

If using API integration:

1. **Enable OData Web Services**
   - Go to Web Services page
   - Publish Photo Storage API
   - Note the OData URL

2. **Configure Authentication**
   - Set up OAuth 2.0 if using cloud
   - Configure service-to-service authentication
   - Create API credentials

3. **Test API Endpoints**
   ```bash
   # Test GET request
   curl -X GET "https://api.businesscentral.dynamics.com/.../photoStorages" \
        -H "Authorization: Bearer {token}"
   ```

## Post-Deployment Configuration

### 1. Database Optimization

```sql
-- Create indexes for better performance (if needed)
CREATE INDEX IX_PhotoStorage_Reference 
ON "Photo Storage"("Reference Type", "Reference No.");
```

### 2. Storage Considerations

Monitor database growth:
- Photo Storage table uses MediaSet
- Plan for regular archival if needed
- Consider blob storage integration for large volumes

### 3. User Training

Provide training on:
- Uploading photos
- Using camera on mobile devices
- Downloading photos
- Managing photo references

## Troubleshooting

### Common Issues

**Issue 1: Extension Won't Publish**
```
Error: The object ID 50100 is already in use
```
**Solution**: Update ID ranges in app.json

**Issue 2: Symbols Not Found**
```
Error: Could not find symbol references
```
**Solution**: Download symbols again (AL: Download Symbols)

**Issue 3: Permission Denied**
```
Error: You do not have permission to Photo Storage
```
**Solution**: Assign Photo Management permission set

**Issue 4: Camera Not Available**
```
Error: Camera is not available on this device
```
**Solution**: This is expected on desktop; use mobile device or Upload instead

### Logs and Diagnostics

Check logs in:
- Event Viewer → Windows Logs → Application
- Business Central Server logs
- AL Console Output in VS Code

## Upgrade Procedure

When releasing new versions:

1. Update version number in app.json
2. Compile and create new .app file
3. Uninstall old version (if needed)
4. Publish new version
5. Sync schema changes
6. Install new version
7. Test thoroughly

```powershell
# Upgrade script
$AppName = "Photo Upload Download System"
$NewVersion = "1.1.0.0"
$OldVersion = "1.0.0.0"

# Publish new version
Publish-NAVApp -ServerInstance $ServerInstance -Path $NewAppFile

# Sync new version
Sync-NAVApp -ServerInstance $ServerInstance -Name $AppName -Version $NewVersion

# Upgrade data
Start-NAVAppDataUpgrade -ServerInstance $ServerInstance -Name $AppName -Version $NewVersion
```

## Rollback Procedure

If issues occur after deployment:

1. Uninstall current version
   ```powershell
   Uninstall-NAVApp -ServerInstance $ServerInstance -Name $AppName
   ```

2. Install previous version
   ```powershell
   Install-NAVApp -ServerInstance $ServerInstance -Name $AppName -Version $OldVersion
   ```

3. Restore database backup if needed

## Performance Tuning

### Optimize Photo Storage

1. **Implement Photo Size Limits**
   - Add validation for max file size
   - Compress images before storage

2. **Enable Caching**
   - Cache frequently accessed photos
   - Use CDN for photo delivery

3. **Archive Old Photos**
   - Create archival process
   - Move old photos to blob storage

## Security Checklist

- [ ] Permission sets configured
- [ ] User access reviewed
- [ ] API authentication enabled
- [ ] HTTPS enforced for API
- [ ] Data classification verified
- [ ] Audit logging enabled
- [ ] Backup procedures tested

## Support and Maintenance

### Regular Maintenance Tasks

1. **Weekly**
   - Monitor storage usage
   - Check error logs
   - Verify backups

2. **Monthly**
   - Review access logs
   - Update documentation
   - Check for updates

3. **Quarterly**
   - Performance review
   - Security audit
   - User feedback review

### Getting Help

- Check README.md for usage instructions
- Review API_INTEGRATION.md for API details
- See CHANGELOG.md for version history
- Contact your Business Central partner for support

## Appendix

### A. Required PowerShell Modules

```powershell
# Install required modules
Install-Module -Name Microsoft.Dynamics.Nav.Management
Install-Module -Name Microsoft.Dynamics.Nav.Apps.Management
```

### B. Environment Variables

```powershell
$env:BC_SERVER_INSTANCE = "BC210"
$env:BC_SERVICE_TIER = "http://localhost:7046/BC210"
```

### C. File Permissions

Ensure service account has:
- Read/Write on extension folder
- Execute on PowerShell scripts
- Access to SQL Server database

### D. Firewall Configuration

Open ports if needed:
- 7046-7049 (BC Web Client)
- 7085-7086 (BC Web Services)

## Deployment Checklist

- [ ] Prerequisites verified
- [ ] app.json configured
- [ ] launch.json configured
- [ ] Symbols downloaded
- [ ] Extension compiled
- [ ] Extension published
- [ ] Extension synced
- [ ] Extension installed
- [ ] Permissions assigned
- [ ] Functionality tested
- [ ] API configured (if applicable)
- [ ] Documentation updated
- [ ] Users trained
- [ ] Backup created

## Success Criteria

The deployment is successful when:
- Extension is installed without errors
- Photo Storage page is accessible
- Upload functionality works
- Download functionality works
- Camera functionality works (on mobile)
- API endpoints respond correctly (if applicable)
- No errors in event logs
- Users can access features per permissions
