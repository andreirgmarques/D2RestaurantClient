unit Unit_Main;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs;

type
  TFormMain = class(TForm)
  private
    { Private declarations }
    FAccountId: Integer;
    FAccountName: String;
    FUserId: Integer;
    FUserName: String;
    FUserEmail: String;
    FUserAdmin: Boolean;
  public
    { Public declarations }
    property AccountId: Integer write FAccountId;
    property AccountName: String write FAccountName;
    property UserId: Integer write FUserId;
    property UserName: String write FUserName;
    property UserEmail: String write FUserEmail;
    property UserAdmin: Boolean write FUserAdmin;
  end;

var
  FormMain: TFormMain;

implementation

{$R *.dfm}

end.
