enum 50106 EmployeeAddress implements AddressProvider
{
    Extensible = true;
    UnknownValueImplementation = AddressProvider = ErrorAddressProviderCodeunit;
    DefaultImplementation = AddressProvider = EmployeeHomeAddress;

    value(0; HomeAddress)
    {
        caption = 'Home Address';
        Implementation = AddressProvider = EmployeeHomeAddress;
    }
    value(1; WorkAddress)
    {
        caption = 'Work Address';
        Implementation = AddressProvider = EmployeeWorkAddressCodeunit;
    }

}