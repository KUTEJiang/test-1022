table 50100 "Photo Storage"
{
    DataClassification = CustomerContent;
    Caption = 'Photo Storage';

    fields
    {
        field(1; "Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Entry No.';
            AutoIncrement = true;
        }
        field(2; "Reference Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Reference Type';
            OptionMembers = Item,Customer,Vendor,Employee,Other;
            OptionCaption = 'Item,Customer,Vendor,Employee,Other';
        }
        field(3; "Reference No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Reference No.';
        }
        field(4; "Photo"; MediaSet)
        {
            DataClassification = CustomerContent;
            Caption = 'Photo';
        }
        field(5; "Description"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(6; "File Name"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'File Name';
        }
        field(7; "Upload Date"; DateTime)
        {
            DataClassification = CustomerContent;
            Caption = 'Upload Date';
        }
        field(8; "Uploaded By"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Uploaded By';
        }
        field(9; "File Size"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'File Size (bytes)';
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(RefKey; "Reference Type", "Reference No.")
        {
        }
    }

    trigger OnInsert()
    begin
        "Upload Date" := CurrentDateTime;
        "Uploaded By" := UserId;
    end;
}
