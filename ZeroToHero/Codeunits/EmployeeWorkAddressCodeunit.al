codeunit 50104 EmployeeWorkAddressCodeunit implements AddressProvider
{
    procedure SendInvitation()
    begin
        Message('Sending invitation to work address');
    end;

    procedure SendGoodies()
    begin
        Message('Sending goodies to work address');
    end;
}