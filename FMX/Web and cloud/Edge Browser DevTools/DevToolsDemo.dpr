program DevToolsDemo;

uses
  System.StartUpCopy,
  FMX.Forms,
  UDemoFrame in '..\..\..\Shared Code\Business Logic\Demo Frame\UDemoFrame.pas' {DemoFrameForm},
  UDevToolsDemo in 'UDevToolsDemo.pas' {DevToolsForm};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TDevToolsForm, DevToolsForm);
  Application.Run;
end.
