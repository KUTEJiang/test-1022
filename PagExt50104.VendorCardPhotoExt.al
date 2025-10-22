pageextension 50104 "Vendor Card Photo Ext" extends "Vendor Card"
{
    actions
    {
        addlast(processing)
        {
            group(PhotoManagement)
            {
                Caption = 'Photo Management';
                Image = Picture;

                action(ViewPhotos)
                {
                    ApplicationArea = All;
                    Caption = 'View Photos';
                    Image = Picture;
                    ToolTip = 'View all photos for this vendor.';
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        PhotoStorage: Record "Photo Storage";
                    begin
                        PhotoStorage.SetRange("Reference Type", PhotoStorage."Reference Type"::Vendor);
                        PhotoStorage.SetRange("Reference No.", Rec."No.");
                        Page.Run(Page::"Photo Storage List", PhotoStorage);
                    end;
                }
                action(UploadPhoto)
                {
                    ApplicationArea = All;
                    Caption = 'Upload Photo';
                    Image = Import;
                    ToolTip = 'Upload a photo for this vendor.';
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        PhotoMgmt: Codeunit "Photo Management";
                        PhotoStorage: Record "Photo Storage";
                    begin
                        PhotoMgmt.UploadPhotoForReference(PhotoStorage."Reference Type"::Vendor, Rec."No.", Rec.Name);
                    end;
                }
            }
        }
    }
}
