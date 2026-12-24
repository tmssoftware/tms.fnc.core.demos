program ContextMenuDemo;

uses
  System.StartUpCopy,
  FMX.Forms,
  UDemoFrame in '..\..\..\Shared Code\Business Logic\Demo Frame\UDemoFrame.pas' {DemoFrameForm},
  UContextMenuDemo in 'UContextMenuDemo.pas' {ContextMenuForm};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TContextMenuForm, ContextMenuForm);
  Application.Run;
end.
