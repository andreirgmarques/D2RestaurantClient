unit Unit_Login;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Imaging.pngimage, Vcl.ExtCtrls, Vcl.StdCtrls,
  System.IniFiles;

type
  TFormLogin = class(TForm)
    PnlContainer: TPanel;
    ImgLogo: TImage;
    PnlInner: TPanel;
    LblTitle: TLabel;
    LblLogin: TLabel;
    EdtLogin: TEdit;
    EdtPassword: TEdit;
    LblPassword: TLabel;
    ChkKeepOpen: TCheckBox;
    BtnLogin: TButton;
    BtnClose: TButton;
    procedure FormActivate(Sender: TObject);
    procedure BtnLoginClick(Sender: TObject);
    procedure BtnCloseClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormLogin: TFormLogin;

implementation

{$R *.dfm}

uses Useful;

procedure TFormLogin.BtnCloseClick(Sender: TObject);
begin
  Self.Close;
end;

procedure TFormLogin.BtnLoginClick(Sender: TObject);
begin
  //
end;

procedure TFormLogin.FormActivate(Sender: TObject);
begin
  var LConfig   := TIniFile.Create('Config.ini');
  var LKeepOpen := LConfig.ReadBool('Login', 'Keep Open', False);

  if LKeepOpen then
  begin
    var LUser           := LConfig.ReadString('Login', 'User', '');
    var LPassword       := LConfig.ReadString('Login', 'Password', '');
    ChkKeepOpen.Checked := True;

    if (LUser <> '') and (LPassword <> '') then
    begin
      EdtLogin.Text    := LUser;
      EdtPassword.Text := DecryptPassword(LPassword);
      BtnLoginClick(Sender);
    end;
  end;
end;

end.
