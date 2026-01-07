unit Unit_Main;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.Grids, Vcl.DBGrids, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, Vcl.StdCtrls, Vcl.Printers, Unit_ThreadPrinter, 
  System.IniFiles, System.IOUtils, Vcl.Menus;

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
    LblPrinter: TLabel;
    CbxPrinters: TComboBox;
    LblLastOrderId: TLabel;
    EdtLastOrderId: TEdit;
    BtnStartPrinter: TButton;
    MtbPrinterSalesOrder: TFDMemTable;
    IntegerField1: TIntegerField;
    IntegerField2: TIntegerField;
    IntegerField3: TIntegerField;
    IntegerField4: TIntegerField;
    StringField1: TStringField;
    DateTimeField1: TDateTimeField;
    FloatField1: TFloatField;
    FloatField2: TFloatField;
    StringField2: TStringField;
    StringField3: TStringField;
    MtbPrinterSalesOrderItems: TFDMemTable;
    IntegerField5: TIntegerField;
    IntegerField6: TIntegerField;
    MtbPrinterSalesOrderItemsid_sales_order: TIntegerField;
    MtbPrinterSalesOrderItemsid_product: TIntegerField;
    MtbPrinterSalesOrderItemsproduct_name: TStringField;
    MtbPrinterSalesOrderItemsid_product_category: TIntegerField;
    MtbPrinterSalesOrderItemsproduct_category_name: TStringField;
    MtbPrinterSalesOrderItemsqty: TFloatField;
    MtbPrinterSalesOrderItemsproduct_price: TFloatField;
    MtbPrinterSalesOrderItemstotal_price: TFloatField;
    MtbPrinterSalesOrderItemsdescription: TStringField;
    MainMenu: TMainMenu;
    ag1: TMenuItem;
    ag2: TMenuItem;
    LblUrlPanel: TLabel;
    EdtUrlPanel: TEdit;
    EdtCode: TEdit;
    LblCode: TLabel;
    BtnParing: TButton;
    EdtWebhook: TEdit;
    LblWebhook: TLabel;
    BtnSendInfoPanel: TButton;
    procedure BtnLoadClick(Sender: TObject);
    procedure BtnStartPrinterClick(Sender: TObject);
    procedure ag1Click(Sender: TObject);
    procedure ag2Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BtnParingClick(Sender: TObject);
    procedure BtnSendInfoPanelClick(Sender: TObject);
  private
    { Private declarations }
    FAccountId: Integer;
    FAccountName: String;
    FUserId: Integer;
    FUserName: String;
    FUserEmail: String;
    FUserAdmin: Boolean;
    FThreadPrinter: TThreadPrinter; 
  public
    { Public declarations }
    property AccountId: Integer write FAccountId;
    property AccountName: String write FAccountName;
    property UserId: Integer write FUserId;
    property UserName: String write FUserName;
    property UserEmail: String write FUserEmail;
    property UserAdmin: Boolean write FUserAdmin;

    procedure LoadPrinters(ALastPrinter: String);
  end;

var
  FormMain: TFormMain;

implementation

{$R *.dfm}

uses D2Restaurant.API, Unit_TagSearch, D2Bridge.Rest.Http;

procedure TFormMain.ag1Click(Sender: TObject);
begin
  if FormTagSearch = nil then
    FormTagSearch := TFormTagSearch.Create(Application);
  FormTagSearch.ShowModal;
end;

procedure TFormMain.ag2Click(Sender: TObject);
begin
  Self.Close;
end;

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

procedure TFormMain.BtnParingClick(Sender: TObject);
begin
  if (EdtUrlPanel.Text = '') or (EdtCode.Text = '') then
  begin
    MessageDlg('URL or code of the Panel fail', TMsgDlgType.mtError, [TMsgDlgBtn.mbOK], 0);
    Exit;
  end;

  var LURL      := BuildURL(EdtUrlPanel.Text, ['api', 'loginqrcode'], ['code=' + EdtCode.Text]);
  var LResponse := RESTGetToJSON(LURL);
  if LResponse.SuccessWithContent then
    EdtWebhook.Text := LResponse.AsJSONObject.GetValue<String>('webhook');
end;

procedure TFormMain.BtnSendInfoPanelClick(Sender: TObject);
begin
  RESTGetToJSON(EdtWebhook.Text + MtbSalesOrderPreparing.FieldByName('id').AsString);
end;

procedure TFormMain.BtnStartPrinterClick(Sender: TObject);
begin
  if CbxPrinters.ItemIndex < 0 then
  begin
    MessageDlg('Select Printer', mtError, [mbOK], 0);
    Exit;
  end;

  CbxPrinters.Enabled     := False;
  EdtLastOrderId.Enabled  := False;
  BtnStartPrinter.Enabled := False;

//  Printer.SetPrinter(CbxPrinters.Text);

  var LConfig := TIniFile.Create(TPath.Combine(TDirectory.GetCurrentDirectory, 'Config.ini'));
  try
    LConfig.WriteString('Printer', 'Last Printer Name', CbxPrinters.Text);
  finally
    LConfig.Free;
  end;
  
  FThreadPrinter := TThreadPrinter.Create(
    CbxPrinters.Text, 
    StrToInt(EdtLastOrderId.Text), 
    MtbPrinterSalesOrder, 
    MtbPrinterSalesOrderItems
  );
end;

procedure TFormMain.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Application.Terminate;
end;

procedure TFormMain.LoadPrinters(ALastPrinter: String);
begin
  CbxPrinters.Items.Clear;
  for var LIndex := 0 to Pred(Printer.Printers.Count) do
    CbxPrinters.Items.Add(Printer.Printers[LIndex]);
  CbxPrinters.ItemIndex := CbxPrinters.Items.IndexOf(ALastPrinter);
end;

end.
