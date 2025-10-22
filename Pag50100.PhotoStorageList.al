page 50100 "Photo Storage List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Photo Storage";
    Caption = 'Photo Storage';
    CardPageId = "Photo Storage Card";
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the entry number.';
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
                }
                field("Uploaded By"; Rec."Uploaded By")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies who uploaded the photo.';
                }
                field("File Size"; Rec."File Size")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the file size in bytes.';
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
                ToolTip = 'Upload a new photo.';
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    PhotoMgmt: Codeunit "Photo Management";
                begin
                    PhotoMgmt.UploadPhoto(Rec);
                end;
            }
            action(DownloadPhoto)
            {
                ApplicationArea = All;
                Caption = 'Download Photo';
                Image = Export;
                ToolTip = 'Download the selected photo.';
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
            action(ViewPhoto)
            {
                ApplicationArea = All;
                Caption = 'View Photo';
                Image = Picture;
                ToolTip = 'View the selected photo.';
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    Page.Run(Page::"Photo Storage Card", Rec);
                end;
            }
            action(DeletePhoto)
            {
                ApplicationArea = All;
                Caption = 'Delete Photo';
                Image = Delete;
                ToolTip = 'Delete the selected photo.';
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    if Confirm('Are you sure you want to delete this photo?', false) then
                        Rec.Delete(true);
                end;
            }
        }
    }
}
