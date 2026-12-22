program EdgePrinting;

uses
  Vcl.Forms,
  UDemoFrame in '..\..\..\Shared Code\Business Logic\Demo Frame\UDemoFrame.pas' {DemoFrameForm},
  UEdgePrinting in 'UEdgePrinting.pas' {Form2};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm2, Form2);
  Application.Run;
end.
