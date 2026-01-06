program D2RestaurantClient;

uses
  Vcl.Forms,
  Unit_Login in 'Unit_Login.pas' {FormLogin},
  Unit_Main in 'Unit_Main.pas' {FormMain},
  Useful in '..\D2Restaurant\Common\Useful.pas',
  Auth.API.Client in '..\D2Restaurant\Common\Auth.API.Client.pas',
  D2Bridge.Rest.Http in '..\D2Restaurant\Common\D2Bridge.Rest.Http.pas',
  D2Restaurant.API in '..\D2Restaurant\Common\D2Restaurant.API.pas',
  SalesOrder.API.Client in '..\D2Restaurant\Common\SalesOrder.API.Client.pas',
  Unit_ThreadPrinter in 'Unit_ThreadPrinter.pas',
  Tag.API.Client in '..\D2Restaurant\Common\Tag.API.Client.pas',
  Unit_TagSearch in 'Unit_TagSearch.pas' {FormTagSearch},
  Unit_Tag in 'Unit_Tag.pas' {FormTag};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TFormLogin, FormLogin);
  Application.Run;
end.
