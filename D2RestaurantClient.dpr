program D2RestaurantClient;

uses
  Vcl.Forms,
  Unit_Login in 'Unit_Login.pas' {FormLogin},
  Unit_Main in 'Unit_Main.pas' {FormMain},
  Useful in '..\D2Restaurant\Common\Useful.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TFormLogin, FormLogin);
  Application.Run;
end.
