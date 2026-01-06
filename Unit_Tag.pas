unit Unit_Tag;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.DBCtrls, Vcl.Mask, Vcl.ExtCtrls, Unit_TagSearch;

type
  TFormTag = class(TForm)
    LblId: TLabel;
    LblType: TLabel;
    LblName: TLabel;
    LblNumber: TLabel;
    LblDescription: TLabel;
    DBTxtId: TDBText;
    DBEdtName: TDBEdit;
    DBEdtNumber: TDBEdit;
    DBMemDescription: TDBMemo;
    LblStatus: TLabel;
    BtnRefresh: TButton;
    BtnSave: TButton;
    BtnDelete: TButton;
    BtnClose: TButton;
    DBCbxType: TDBComboBox;
    DBCbxStatus: TDBComboBox;
    procedure BtnSaveClick(Sender: TObject);
    procedure BtnDeleteClick(Sender: TObject);
    procedure BtnCloseClick(Sender: TObject);
    procedure BtnRefreshClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormTag: TFormTag;

implementation

{$R *.dfm}

uses D2Restaurant.API;

procedure TFormTag.BtnCloseClick(Sender: TObject);
begin
  if FormTagSearch.MtbTag.FieldByName('id').AsInteger <= 0 then
    FormTagSearch.MtbTag.Cancel;
  Self.Close;
end;

procedure TFormTag.BtnDeleteClick(Sender: TObject);
begin
  if FormTagSearch.MtbTag.FieldByName('id').AsInteger > 0 then
  begin
    var LResponse := D2RestaurantAPI.Tag.DeleteTag(FormTagSearch.MtbTag);
    if not LResponse.Success then
    begin
      MessageDlg('It was not possible to record the recording.' + sLineBreak + LResponse.StatusText, mtError, [mbOK], 0);
      Exit;
    end;
  end;

  FormTagSearch.MtbTag.Delete;
  Self.Close;
end;

procedure TFormTag.BtnRefreshClick(Sender: TObject);
begin
  if FormTagSearch.MtbTag.FieldByName('id').AsInteger > 0 then
  begin
    var LResponse := D2RestaurantAPI.Tag.GetTag(FormTagSearch.MtbTag.FieldByName('id').AsInteger);
    if LResponse.Success then
      LResponse.ToDataSet(FormTagSearch.MtbTag, 'data');
  end
  else begin
    MessageDlg('This record not save in EndPoint yet.', mtError, [mbOK], 0);
  end;
end;

procedure TFormTag.BtnSaveClick(Sender: TObject);
begin
  var LResponse: ID2BridgeRestResponse;
  if FormTagSearch.MtbTag.FieldByName('id').AsInteger > 0 then
    LResponse := D2RestaurantAPI.Tag.SaveTag(FormTagSearch.MtbTag)
  else
    LResponse := D2RestaurantAPI.Tag.NewTag(FormTagSearch.MtbTag);

  if LResponse.Success then
  begin
    FormTagSearch.MtbTag.Edit;
    if FormTagSearch.MtbTag.FieldByName('id').AsInteger <= 0 then
      FormTagSearch.MtbTag.FieldByName('id').AsInteger := LResponse.AsJSONObject.GetValue<Integer>('id');
    FormTagSearch.MtbTag.Post;
    Self.Close;
  end
  else begin
    MessageDlg('It was not possible to record the recording.' + sLineBreak + LResponse.StatusText, mtError, [mbOK], 0);
  end;
end;

end.
