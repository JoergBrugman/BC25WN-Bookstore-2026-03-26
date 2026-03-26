pageextension 50103 "Book List Resources Demo" extends "Book List"
{
    actions
    {
        addlast(Demo)
        {
            action(ResourcesList)
            {
                Caption = 'List of Resources';
                ApplicationArea = All;
                Image = Process;
                ToolTip = 'Executes the List of Resources action.';

                trigger OnAction()
                var
                    ResourcesList: List of [Text];
                    Txt: Text;
                    TxtBuilder: TextBuilder;
                begin
                    ResourcesList := NavApp.ListResources();
                    foreach Txt in ResourcesList do
                        TxtBuilder.AppendLine(Txt);
                    Message(TxtBuilder.ToText());
                end;
            }
            action(ReadCSVResource)
            {
                Caption = 'Read CSV-Resource';
                ApplicationArea = All;
                Image = Process;
                ToolTip = 'Executes the Read CSV-Resource action.';

                trigger OnAction()
                var
                    ResourceStream: InStream;
                    ValueTxt: Text;
                begin
                    NavApp.GetResource('ProgrammingLanguages.csv', ResourceStream);
                    while not ResourceStream.EOS do begin
                        ResourceStream.ReadText(ValueTxt);
                        Message(ValueTxt);
                    end;
                end;
            }
            action(ReadPNGResource)
            {
                Caption = 'Read PNG-Resource';
                ApplicationArea = All;
                Image = Process;
                ToolTip = 'Executes the Read PNG-Resource action.';

                trigger OnAction()
                var
                    Customer: Record Customer;
                    ResourceStream: InStream;
                begin
                    NavApp.GetResource('Dynamics_365_Business_Central_logo.png', ResourceStream);
                    Customer.Init();
                    Customer."No." := '';
                    Customer.Insert(true);
                    Customer.Image.ImportStream(ResourceStream, 'Demo Picture');
                    Customer.Modify();
                    Page.Run(Page::"Customer Card", Customer);
                end;
            }
        }
    }
}