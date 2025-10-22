pageextension 50102 "Item Card Photo Ext" extends "Item Card"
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
                    ToolTip = 'View all photos for this item.';
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        PhotoStorage: Record "Photo Storage";
                    begin
                        PhotoStorage.SetRange("Reference Type", PhotoStorage."Reference Type"::Item);
                        PhotoStorage.SetRange("Reference No.", Rec."No.");
                        Page.Run(Page::"Photo Storage List", PhotoStorage);
                    end;
                }
                action(UploadItemPhoto)
                {
                    ApplicationArea = All;
                    Caption = 'Upload Photo';
                    Image = Import;
                    ToolTip = 'Upload a photo for this item.';
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        PhotoMgmt: Codeunit "Photo Management";
                        PhotoStorage: Record "Photo Storage";
                    begin
                        PhotoMgmt.UploadPhotoForReference(PhotoStorage."Reference Type"::Item, Rec."No.", Rec.Description);
                    end;
                }
                action(TakeItemPhoto)
                {
                    ApplicationArea = All;
                    Caption = 'Take Photo';
                    Image = Camera;
                    ToolTip = 'Take a photo for this item using camera.';
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        PhotoMgmt: Codeunit "Photo Management";
                        PhotoStorage: Record "Photo Storage";
                    begin
                        PhotoStorage.Init();
                        PhotoStorage."Reference Type" := PhotoStorage."Reference Type"::Item;
                        PhotoStorage."Reference No." := Rec."No.";
                        PhotoStorage.Description := Rec.Description;
                        PhotoMgmt.TakePhoto(PhotoStorage);
                    end;
                }
            }
        }
    }
}
