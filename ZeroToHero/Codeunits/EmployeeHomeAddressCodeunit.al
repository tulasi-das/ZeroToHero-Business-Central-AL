codeunit 50103 EmployeeHomeAddress implements AddressProvider
{
    procedure SendInvitation()
    begin
        Message('Sending invitation to home address');
    end;

    procedure SendGoodies()
    begin
        Message('Sending goodies to home address');
    end;
}