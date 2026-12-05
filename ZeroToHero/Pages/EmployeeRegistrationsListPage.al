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
                field(Address; Rec.Address)
                {
                    ApplicationArea = All;
                    Caption = 'Address';
                }
                field(TimeOfTheday; Rec.TimeOfTheday)
                {
                    ApplicationArea = All;
                    Caption = 'Time Of The Day';
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action(SendInvitation)
            {
                ApplicationArea = All;
                Caption = 'Send Invitation';
                trigger OnAction()
                var
                    EmployeeInvitation: Codeunit EmployeeInvitation;
                begin
                    EmployeeInvitation.SendInvitation(Rec.Address);
                end;
            }
            action(SendGoodies)
            {
                ApplicationArea = All;
                Caption = 'Send Goodies';
                trigger OnAction()
                var
                    EmployeeInvitation: Codeunit EmployeeInvitation;
                begin
                    EmployeeInvitation.SendGoodies(Rec.Address);
                end;
            }
            action(SendInvitationInterface)
            {
                ApplicationArea = All;
                Caption = 'Send Invitation impl Interface';
                trigger OnAction()
                var
                    AddressProvider: Interface AddressProvider;
                begin
                    AddressProvider := Rec.Address;
                    AddressProvider.SendInvitation();
                end;
            }
            action(SendGoodiesInterface)
            {
                ApplicationArea = All;
                Caption = 'Send Goodies impl Interface';
                trigger OnAction()
                var
                    AddressProvider: Interface AddressProvider;
                begin
                    AddressProvider := Rec.Address;
                    AddressProvider.SendGoodies();
                end;
            }
            action(Greet)
            {
                ApplicationArea = All;
                Caption = 'Greet Employee';
                trigger OnAction()
                var
                    InterfaceSendGoodMorning: Interface SendGoodMorning;
                    InterfaceSendGoodAfternoon: Interface SendGoodAfternoon;
                    EmployeeSendGreetings: Codeunit EmployeeSendGreeeings;
                begin
                    InterfaceSendGoodMorning := EmployeeSendGreetings;

                    if Rec.TimeOfTheday < 12 then
                        InterfaceSendGoodMorning.GreetGoodMorning()
                    else
                        if InterfaceSendGoodMorning is SendGoodAfternoon then begin
                            InterfaceSendGoodAfternoon := InterfaceSendGoodMorning as SendGoodAfternoon;
                            InterfaceSendGoodAfternoon.GreetGoodAfternoon();
                        end;
                end;
            }
            action(SendGeneralGreetings)
            {
                ApplicationArea = All;
                Caption = 'Send General Greetings';
                trigger OnAction()
                var
                    InterfaceSendGoodMorning: Interface SendGreetings;
                    EmployeeSendGreetings: Codeunit EmployeeSendGeneralGreetings;
                begin
                    InterfaceSendGoodMorning := EmployeeSendGreetings;
                    InterfaceSendGoodMorning.GreetGoodMorning();
                end;
            }
        }

    }

    var
        myInt: Integer;
}
