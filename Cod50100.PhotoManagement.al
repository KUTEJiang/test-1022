codeunit 50100 "Photo Management"
{
    procedure UploadPhoto(var PhotoStorage: Record "Photo Storage")
    var
        InStr: InStream;
        FileName: Text;
        FileSize: Integer;
    begin
        if PhotoStorage."Entry No." = 0 then begin
            PhotoStorage.Insert(true);
            Commit();
        end;

        FileName := '';
        if UploadIntoStream('Select Photo', '', 'Image Files (*.jpg;*.jpeg;*.png;*.gif;*.bmp)|*.jpg;*.jpeg;*.png;*.gif;*.bmp', FileName, InStr) then begin
            PhotoStorage.Photo.ImportStream(InStr, FileName);
            PhotoStorage."File Name" := CopyStr(FileName, 1, MaxStrLen(PhotoStorage."File Name"));
            PhotoStorage."Upload Date" := CurrentDateTime;
            PhotoStorage."Uploaded By" := UserId;
            PhotoStorage.Modify(true);
            Message('Photo uploaded successfully.');
        end;
    end;

    procedure DownloadPhoto(var PhotoStorage: Record "Photo Storage")
    var
        TenantMedia: Record "Tenant Media";
        OutStr: OutStream;
        InStr: InStream;
        FileName: Text;
        TempBlob: Codeunit "Temp Blob";
    begin
        if not PhotoStorage.Photo.HasValue then begin
            Error('No photo to download.');
        end;

        TenantMedia.SetAutoCalcFields(Content);
        if TenantMedia.Get(PhotoStorage.Photo.MediaId) then begin
            TenantMedia.Content.CreateInStream(InStr);
            TempBlob.CreateOutStream(OutStr);
            CopyStream(OutStr, InStr);

            FileName := PhotoStorage."File Name";
            if FileName = '' then
                FileName := 'photo_' + Format(PhotoStorage."Entry No.") + '.jpg';

            TempBlob.CreateInStream(InStr);
            DownloadFromStream(InStr, 'Download Photo', '', '', FileName);
        end else
            Error('Unable to retrieve photo data.');
    end;

    procedure ClearPhoto(var PhotoStorage: Record "Photo Storage")
    begin
        if not Confirm('Are you sure you want to clear the photo?', false) then
            exit;

        Clear(PhotoStorage.Photo);
        PhotoStorage.Modify(true);
        Message('Photo cleared successfully.');
    end;

    procedure TakePhoto(var PhotoStorage: Record "Photo Storage")
    var
        CameraProvider: Codeunit Camera;
        PictureInStream: InStream;
        PictureName: Text;
    begin
        if PhotoStorage."Entry No." = 0 then begin
            PhotoStorage.Insert(true);
            Commit();
        end;

        if CameraProvider.IsAvailable() then begin
            CameraProvider.RequestPictureAsync();
        end else
            Error('Camera is not available on this device.');
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::Camera, 'PictureAvailable', '', false, false)]
    local procedure OnPictureAvailable(PictureName: Text; PictureInStream: InStream)
    var
        PhotoStorage: Record "Photo Storage";
    begin
        if PhotoStorage.FindLast() then begin
            PhotoStorage.Photo.ImportStream(PictureInStream, PictureName);
            PhotoStorage."File Name" := CopyStr(PictureName, 1, MaxStrLen(PhotoStorage."File Name"));
            PhotoStorage."Upload Date" := CurrentDateTime;
            PhotoStorage."Uploaded By" := UserId;
            PhotoStorage.Modify(true);
            Message('Photo captured successfully.');
        end;
    end;

    procedure UploadPhotoForReference(ReferenceType: Option; ReferenceNo: Code[20]; Description: Text[100])
    var
        PhotoStorage: Record "Photo Storage";
    begin
        PhotoStorage.Init();
        PhotoStorage."Reference Type" := ReferenceType;
        PhotoStorage."Reference No." := ReferenceNo;
        PhotoStorage.Description := Description;
        PhotoStorage.Insert(true);
        Commit();

        UploadPhoto(PhotoStorage);
    end;

    procedure GetPhotosForReference(ReferenceType: Option; ReferenceNo: Code[20]): Integer
    var
        PhotoStorage: Record "Photo Storage";
    begin
        PhotoStorage.SetRange("Reference Type", ReferenceType);
        PhotoStorage.SetRange("Reference No.", ReferenceNo);
        exit(PhotoStorage.Count);
    end;

    procedure DeletePhotosForReference(ReferenceType: Option; ReferenceNo: Code[20])
    var
        PhotoStorage: Record "Photo Storage";
    begin
        PhotoStorage.SetRange("Reference Type", ReferenceType);
        PhotoStorage.SetRange("Reference No.", ReferenceNo);
        if PhotoStorage.FindSet() then
            PhotoStorage.DeleteAll(true);
    end;

    procedure ImportPhotoFromBase64(var PhotoStorage: Record "Photo Storage"; Base64Text: Text; FileName: Text)
    var
        TempBlob: Codeunit "Temp Blob";
        Base64Convert: Codeunit "Base64 Convert";
        OutStr: OutStream;
        InStr: InStream;
    begin
        if PhotoStorage."Entry No." = 0 then begin
            PhotoStorage.Insert(true);
            Commit();
        end;

        TempBlob.CreateOutStream(OutStr);
        Base64Convert.FromBase64(Base64Text, OutStr);
        TempBlob.CreateInStream(InStr);

        PhotoStorage.Photo.ImportStream(InStr, FileName);
        PhotoStorage."File Name" := CopyStr(FileName, 1, MaxStrLen(PhotoStorage."File Name"));
        PhotoStorage."Upload Date" := CurrentDateTime;
        PhotoStorage."Uploaded By" := UserId;
        PhotoStorage.Modify(true);
    end;

    procedure ExportPhotoToBase64(var PhotoStorage: Record "Photo Storage"): Text
    var
        TenantMedia: Record "Tenant Media";
        Base64Convert: Codeunit "Base64 Convert";
        InStr: InStream;
        Base64Text: Text;
    begin
        if not PhotoStorage.Photo.HasValue then
            Error('No photo available to export.');

        TenantMedia.SetAutoCalcFields(Content);
        if TenantMedia.Get(PhotoStorage.Photo.MediaId) then begin
            TenantMedia.Content.CreateInStream(InStr);
            Base64Text := Base64Convert.ToBase64(InStr);
            exit(Base64Text);
        end else
            Error('Unable to retrieve photo data.');
    end;
}
