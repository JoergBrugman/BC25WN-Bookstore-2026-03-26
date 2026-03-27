codeunit 50104 "Book Type None Impl." implements "Book Type Process"
{
    procedure StartDeployBook()
    begin
        Message('Keine Bereitstellung möglich');
    end;

    procedure StartDeliverBook()
    begin
        Message('Keine Auslieferung möglich');
    end;
}