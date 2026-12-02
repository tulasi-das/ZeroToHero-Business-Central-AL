page 50112 EmployeeRegistrationsList
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = EmployeeRegistrations;
    Caption = 'Employee Registration List';
    CardPageId = EmployeeRegistrationsCardPage;
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(EmployeeRegistrations)
            {
                field(EmployeeRegistrationNumber; Rec.EmployeeRegistrationNumber)
                {
                    ApplicationArea = All;
                    Caption = 'Registration Number';
                }
                field(EmployeeName; Rec.EmployeeName)
                {
                    ApplicationArea = All;
                    Caption = 'Employee Name';
                }
                field(EmployeeRegistrationStatus; Rec.EmployeeRegistrationStatus)
                {
                    ApplicationArea = All;
                    Caption = 'Registration Status';
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action(UploadEmployeeFile)
            {
                ApplicationArea = All;
                Caption = 'Upload Employee File';
                trigger OnAction()
                var
                    EmployeeOperations: Codeunit EmployeeFileOperatoins;
                begin
                    EmployeeOperations.UploadEmployeeFile(Rec.EmployeeRegistrationNumber);
                end;
            }
            action(DownloadEmployeeFile)
            {
                ApplicationArea = All;
                Caption = 'Download Employee File';
                trigger OnAction()
                var
                    EmployeeOperations: Codeunit EmployeeFileOperatoins;
                begin
                    EmployeeOperations.DownloadEmployeeFile(Rec.EmployeeRegistrationNumber);
                end;
            }
            action(ViewEmployeeFile)
            {
                ApplicationArea = All;
                Caption = 'View Employee File';
                trigger OnAction()
                var
                    EmployeeOperations: Codeunit EmployeeFileOperatoins;
                begin
                    EmployeeOperations.ViewFile(Rec.EmployeeRegistrationNumber);
                end;
            }
            action(DownloadEmployeeInfo)
            {
                ApplicationArea = All;
                Caption = 'Download Employee Info';
                trigger OnAction()
                var
                    EmployeeOperations: Codeunit EmployeeFileOperatoins;
                begin
                    EmployeeOperations.DownloadEmployeeInfo(Rec);
                end;
            }
        }
    }
    var
        myInt: Integer;
}
