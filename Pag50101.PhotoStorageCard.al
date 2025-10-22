page 50101 "Photo Storage Card"
{
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "Photo Storage";
    Caption = 'Photo Storage Card';

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the entry number.';
                    Editable = false;
                }
                field("Reference Type"; Rec."Reference Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the reference type.';
                }
                field("Reference No."; Rec."Reference No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the reference number.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the description.';
                }
                field("File Name"; Rec."File Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the file name.';
                }
                field("Upload Date"; Rec."Upload Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the upload date and time.';
                    Editable = false;
                }
                field("Uploaded By"; Rec."Uploaded By")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies who uploaded the photo.';
                    Editable = false;
                }
                field("File Size"; Rec."File Size")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the file size in bytes.';
                    Editable = false;
                }
            }
            group(PhotoPreview)
            {
                Caption = 'Photo Preview';

                field(Photo; Rec.Photo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Photo preview.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(UploadPhoto)
            {
                ApplicationArea = All;
                Caption = 'Upload Photo';
                Image = Import;
                ToolTip = 'Upload a photo.';
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    PhotoMgmt: Codeunit "Photo Management";
                begin
                    PhotoMgmt.UploadPhoto(Rec);
                    CurrPage.Update(false);
                end;
            }
            action(DownloadPhoto)
            {
                ApplicationArea = All;
                Caption = 'Download Photo';
                Image = Export;
                ToolTip = 'Download the photo.';
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    PhotoMgmt: Codeunit "Photo Management";
                begin
                    PhotoMgmt.DownloadPhoto(Rec);
                end;
            }
            action(DeletePhoto)
            {
                ApplicationArea = All;
                Caption = 'Clear Photo';
                Image = Delete;
                ToolTip = 'Clear the photo from this record.';
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    PhotoMgmt: Codeunit "Photo Management";
                begin
                    PhotoMgmt.ClearPhoto(Rec);
                    CurrPage.Update(false);
                end;
            }
            action(TakePhoto)
            {
                ApplicationArea = All;
                Caption = 'Take Photo';
                Image = Camera;
                ToolTip = 'Take a photo using device camera.';
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    PhotoMgmt: Codeunit "Photo Management";
                begin
                    PhotoMgmt.TakePhoto(Rec);
                    CurrPage.Update(false);
                end;
            }
        }
    }
}
