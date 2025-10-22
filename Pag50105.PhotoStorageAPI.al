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
    Caption = 'Photo Storage API';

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
        exit(true);
    end;

    trigger OnModifyRecord(): Boolean
    var
        PhotoMgmt: Codeunit "Photo Management";
    begin
        if PhotoBase64 <> '' then
            PhotoMgmt.ImportPhotoFromBase64(Rec, PhotoBase64, Rec."File Name");
        exit(true);
    end;
}
