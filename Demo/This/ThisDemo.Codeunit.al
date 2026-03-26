namespace GetUse.Academy.Bookstore.Demo.This;

codeunit 50101 "This-Demo"
{
    trigger OnRun()
    begin
        SetStateVar('Level 1');
        Message('In unrsprünglischer CU: %1', GetStateVar());
        CallThisProcedure(this);
        Message('In unrsprünglischer CU: %1', GetStateVar());
        ThisDemoClient.ThisClientProcedure(this);
        Message('In unrsprünglischer CU: %1', GetStateVar());
    end;

    procedure SetStateVar(Txt: Text)
    begin
        StateVar := Txt;
    end;

    procedure GetStateVar(): Text
    begin
        exit(StateVar);
    end;

    local procedure CallThisProcedure(ThisDemoCodeunit: Codeunit "This-Demo")
    begin
        Message('In Referenz-CU: %1', ThisDemoCodeunit.GetStateVar());
        ThisDemoCodeunit.SetStateVar('Level 2');
        Message('In Referenz-CU: %1', ThisDemoCodeunit.GetStateVar());
    end;


    var
        StateVar: Text;
        ThisDemoClient: Codeunit "This-Demo Client";
}