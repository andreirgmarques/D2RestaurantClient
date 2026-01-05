unit Unit_Login;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Imaging.pngimage, Vcl.ExtCtrls, Vcl.StdCtrls,
  System.IniFiles, System.IOUtils;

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
    procedure FormDestroy(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormLogin: TFormLogin;

implementation

{$R *.dfm}

uses Useful, D2Restaurant.API, Unit_Main;

procedure TFormLogin.BtnCloseClick(Sender: TObject);
begin
  Self.Close;
end;

procedure TFormLogin.BtnLoginClick(Sender: TObject);
begin
  if Length(EdtLogin.Text) < 7 then
  begin
    MessageDlg('User invalid', TMsgDlgType.mtError, [TMsgDlgBtn.mbOK], 0);
    Exit;
  end;

  if Length(EdtPassword.Text) < 6 then
  begin
    MessageDlg('Password invalid', TMsgDlgType.mtError, [TMsgDlgBtn.mbOK], 0);
    Exit;
  end;

  if D2RestaurantAPI = nil then
    D2RestaurantAPI := TD2RestaurantAPI.Create;
  D2RestaurantAPI.Core.SetTestMode;

  var LAuthResponse := D2RestaurantAPI.Auth.Login(EdtLogin.Text, EdtPassword.Text);
  if not LAuthResponse.Success then
  begin
    if LAuthResponse.StatusCode = HTTPStatus.ErrorUnauthorized then
    begin
      MessageDlg('User or password invalid', TMsgDlgType.mtError, [TMsgDlgBtn.mbOK], 0);
    end
    else begin
      MessageDlg(
        'Error logging in.' + sLineBreak +
        'Code: ' + IntToStr(LAuthResponse.StatusCode) + sLineBreak +
        'Message: ' + LAuthResponse.StatusText,
        TMsgDlgType.mtError, [TMsgDlgBtn.mbOK], 0
      );
    end;
    Exit;
  end;

  var LCurrentUser := D2RestaurantAPI.Auth.CurrentUser;
  if not LCurrentUser.Success then
  begin
    MessageDlg('Error retrieving data from the endpoint. Please try again later', TMsgDlgType.mtError, [TMsgDlgBtn.mbOK], 0);
    Exit;
  end;

  var LLastPrinterName  := '';
  var LLastSalesOrderId := 0;
  var LConfig           := TIniFile.Create(TPath.Combine(TDirectory.GetCurrentDirectory, 'Config.ini'));
  try
    LConfig.WriteBool('Login', 'Keep Open', ChkKeepOpen.Checked);
    if ChkKeepOpen.Checked then
    begin
      LConfig.WriteString('Login', 'User', EdtLogin.Text);
      LConfig.WriteString('Login', 'Password', EncryptPassword(EdtPassword.Text));
    end
    else begin
      LConfig.WriteString('Login', 'User', '');
      LConfig.WriteString('Login', 'Password', '');
    end;
    LLastPrinterName  := LConfig.ReadString('Printer', 'Last Printer Name', '');
    LLastSalesOrderId := LConfig.ReadInteger('Printer', 'Last Sales Order Id', 0);
  finally
    LConfig.Free;
  end;

  var LJSONUser        := LCurrentUser.AsJSONObject;
  FormMain             := TFormMain.Create(Application);
  FormMain.AccountId   := LJSONUser.GetValue<Integer>('accountid');
  FormMain.AccountName := LJSONUser.GetValue<String>('accountname');
  FormMain.UserId      := LJSONUser.GetValue<Integer>('userid');
  FormMain.UserName    := LJSONUser.GetValue<String>('username');
  FormMain.UserEmail   := LJSONUser.GetValue<String>('useremail');
  FormMain.UserAdmin   := LJSONUser.GetValue<Boolean>('useradmin');
  FormMain.LoadPrinters(LLastPrinterName);
  FormMain.EdtLastOrderId.Text := LLastSalesOrderId.ToString;
  FormMain.ShowModal;
end;

procedure TFormLogin.FormActivate(Sender: TObject);
begin
  var LConfig     := TIniFile.Create(TPath.Combine(TDirectory.GetCurrentDirectory, 'Config.ini'));
  try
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
  finally
    LConfig.Free;
  end;
end;

procedure TFormLogin.FormDestroy(Sender: TObject);
begin
  if D2RestaurantAPI <> nil then
    D2RestaurantAPI.Free;
end;

end.
