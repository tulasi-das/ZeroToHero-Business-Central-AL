codeunit 50102 EmployeeInvitation
{
    internal procedure SendInvitation(EmployeeAddress: Enum EmployeeAddress)
    begin
        case EmployeeAddress of
            EmployeeAddress::HomeAddress:
                Message('Sending invitation to home address');
            EmployeeAddress::WorkAddress:
                Message('Sending invitation to work address');
        end;
    end;

    internal procedure SendGoodies(EmployeeAddress: Enum EmployeeAddress)
    begin
        case EmployeeAddress of
            EmployeeAddress::HomeAddress:
                Message('Sending goodies to home address');
            EmployeeAddress::WorkAddress:
                Message('Sending goodies to work address');
        end;
    end;
}