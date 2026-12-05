codeunit 50107 EmployeeSendGeneralGreetings implements SendGreetings
{
    procedure SendGreetings()
    begin
        Message('Hellow how are you?');
    end;

    procedure GreetGoodMorning()
    begin
        Message('Good Morning');
    end;

    procedure GreetGoodAfternoon()
    begin
        Message('Good Afternoon');
    end;
}