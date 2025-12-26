unit Unit_Main;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.Grids, Vcl.DBGrids, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, Vcl.StdCtrls;

type
  TFormMain = class(TForm)
    DbgSalesOrderPreparing: TDBGrid;
    DscSalesOrderPreparing: TDataSource;
    MtbSalesOrderPreparing: TFDMemTable;
    MtbSalesOrderPreparingid: TIntegerField;
    MtbSalesOrderPreparingid_account: TIntegerField;
    MtbSalesOrderPreparingid_user: TIntegerField;
    MtbSalesOrderPreparingid_tag: TIntegerField;
    MtbSalesOrderPreparingtag_name: TStringField;
    MtbSalesOrderPreparingdate: TDateTimeField;
    MtbSalesOrderPreparingtotal_price: TFloatField;
    MtbSalesOrderPreparingtotal_qty: TFloatField;
    MtbSalesOrderPreparingdescription: TStringField;
    MtbSalesOrderPreparingstatus: TStringField;
    BtnLoad: TButton;
    procedure BtnLoadClick(Sender: TObject);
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

uses D2Restaurant.API;

procedure TFormMain.BtnLoadClick(Sender: TObject);
begin
  var LSalesOrder := D2RestaurantAPI.SalesOrder.SalesOrderPreparing;

  if LSalesOrder.SuccessWithContent then
  begin
    MtbSalesOrderPreparing.Close;
    MtbSalesOrderPreparing.CreateDataSet;
    LSalesOrder.ToDataSet(MtbSalesOrderPreparing, 'data');
  end;
end;

end.
