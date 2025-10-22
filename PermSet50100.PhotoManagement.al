permissionset 50100 "Photo Management"
{
    Assignable = true;
    Caption = 'Photo Management';
    
    Permissions = 
        tabledata "Photo Storage" = RIMD,
        table "Photo Storage" = X,
        page "Photo Storage List" = X,
        page "Photo Storage Card" = X,
        codeunit "Photo Management" = X;
}
