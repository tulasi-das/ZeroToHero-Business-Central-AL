codeunit 50106 EmployeeSendGreeeings implements SendGoodAfternoon, SendGoodMorning
{
    procedure GreetGoodMorning()
    begin
        Message('Good Morning');
    end;

    procedure GreetGoodAfternoon()
    begin
        Message('Good Afternoon');
    end;
}