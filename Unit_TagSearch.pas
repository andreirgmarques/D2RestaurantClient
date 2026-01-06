unit Unit_TagSearch;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Data.DB, Vcl.Grids, Vcl.DBGrids, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TFormTagSearch = class(TForm)
    BtnLoad: TButton;
    BtnNew: TButton;
    BtnEdit: TButton;
    BtnDelete: TButton;
    DbgTag: TDBGrid;
    DscTag: TDataSource;
    MtbTag: TFDMemTable;
    MtbTagid: TIntegerField;
    MtbTagid_account: TIntegerField;
    MtbTagtag_type: TStringField;
    MtbTagname: TStringField;
    MtbTagnumber: TStringField;
    MtbTagdescription: TStringField;
    MtbTagstatus: TStringField;
    procedure BtnLoadClick(Sender: TObject);
    procedure BtnEditClick(Sender: TObject);
    procedure BtnNewClick(Sender: TObject);
    procedure BtnDeleteClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormTagSearch: TFormTagSearch;

implementation

{$R *.dfm}

uses D2Restaurant.API, Unit_Tag;

procedure TFormTagSearch.BtnDeleteClick(Sender: TObject);
begin
  if not MtbTag.IsEmpty then
  begin
    if FormTag = nil then
      FormTag := TFormTag.Create(Application);
    FormTag.BtnDeleteClick(Sender);
  end;
end;

procedure TFormTagSearch.BtnEditClick(Sender: TObject);
begin
  if not MtbTag.IsEmpty then
  begin
    if FormTag = nil then
      FormTag := TFormTag.Create(Application);
    FormTag.ShowModal;
  end;
end;

procedure TFormTagSearch.BtnLoadClick(Sender: TObject);
begin
  var LTagResponse := D2RestaurantAPI.Tag.GetTags;
  if LTagResponse.Success then
  begin
    MtbTag.Close;
    MtbTag.CreateDataSet;
    LTagResponse.ToDataSet(MtbTag, 'data');
    MtbTag.First;
  end;
end;

procedure TFormTagSearch.BtnNewClick(Sender: TObject);
begin
  MtbTag.Append;
  if FormTag = nil then
    FormTag := TFormTag.Create(Application);
  FormTag.ShowModal;
end;

end.
