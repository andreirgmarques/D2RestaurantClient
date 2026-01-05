unit Unit_ThreadPrinter;

interface

uses
  System.Classes, System.SysUtils, Data.DB, FireDAC.Comp.Client, System.JSON, System.IniFiles,
  System.IOUtils, VCL.Printers;

type
  TThreadPrinter = class(TThread)
  private
    FLastId: Integer;
    FPrinterName: string;
    FMtbSalesOrder: TFDMemTable;
    FMtbSalesOrderItem: TFDMemTable;
    procedure CheckSalesOrder;
    procedure PrintSalesOrder;
  public
    constructor Create(APrinterName: string; ALastId: Integer; AMtbSalesOrder, AMtbSalesOrderItem: TFDMemTable); reintroduce;
    procedure Execute; override;
  end;

implementation

{ TThreadPrinter }

uses D2Restaurant.API;

procedure TThreadPrinter.CheckSalesOrder;
begin
  var LSalesOrderResponse := D2RestaurantAPI.SalesOrder.SalesOrderPreparing(FLastId);
  if LSalesOrderResponse.SuccessWithContent then
  begin
    var LJSONSalesOrders := LSalesOrderResponse.AsJSONObject.GetValue<TJSONArray>('data');
    for var LJSONSalesOrder in LJSONSalesOrders do
    begin
      var LSalesOrderItemResponse := D2RestaurantAPI.SalesOrder.SalesOrderPreparing(LJSONSalesOrder.GetValue<Integer>('id'));
      if LSalesOrderItemResponse.SuccessWithContent then
      begin
        FMtbSalesOrder.Close;
        FMtbSalesOrder.CreateDataSet;
        FMtbSalesOrderItem.Close;
        FMtbSalesOrderItem.CreateDataSet;
        LSalesOrderItemResponse.ToDataSet(FMtbSalesOrder, 'data', FMtbSalesOrderItem, 'items');
        if not FMtbSalesOrder.IsEmpty then
        begin
          FMtbSalesOrder.First;
          while not FMtbSalesOrder.Eof do
          begin
            if FMtbSalesOrder.FieldByName('id').AsInteger > FLastId then
            begin
              FLastId := FMtbSalesOrder.FieldByName('id').AsInteger;
              var LConfig := TIniFile.Create(TPath.Combine(TDirectory.GetCurrentDirectory, 'Config.ini'));
              try
                LConfig.WriteInteger('Printer', 'Last Sales Order Id', FLastId);
              finally
                LConfig.Free;
              end;
            end;
            Self.PrintSalesOrder;
            FMtbSalesOrder.Next;
          end;
        end;
      end;
    end;
  end;
end;

constructor TThreadPrinter.Create(APrinterName: string; ALastId: Integer;
  AMtbSalesOrder, AMtbSalesOrderItem: TFDMemTable);
begin
  FPrinterName       := APrinterName;
  FLastId            := ALastId;
  FMtbSalesOrder     := AMtbSalesOrder;
  FMtbSalesOrderItem := AMtbSalesOrderItem;

  inherited Create(False);

  Self.FreeOnTerminate := True;
end;

procedure TThreadPrinter.Execute;
begin
  while not Self.Terminated do
  begin
    Sleep(1000);
    Self.CheckSalesOrder;
  end;
end;

procedure TThreadPrinter.PrintSalesOrder;
begin
  if FMtbSalesOrderItem.IsEmpty then
    Exit;

  var LCmdPrint := #27#64 + // Reset ESC/POS

    '***** THIS IS NOT A TAX DOC *****' + #13#10#13#10 +

    'DOCUMENT CONFERENCE'#13#10 + 'TAG: ' + FMtbSalesOrder.FieldByName('tag_name').AsString + #13#10#13#10 +

    'Date: ' + FMtbSalesOrder.FieldByName('date').AsString + #13#10 +

    '----------------------------------------' + #13#10 + 'DESCRIPTION                QTY     TOTAL' + #13#10 +
    '----------------------------------------' + #13#10;

  FMtbSalesOrderItem.First;
  while not FMtbSalesOrderItem.Eof do
  begin
    LCmdPrint := LCmdPrint + Copy(FMtbSalesOrderItem.FieldByName('product_name').AsString, 1, 24).PadRight(24) +
    // Description
      FMtbSalesOrderItem.FieldByName('qty').AsFloat.ToString.PadLeft(6) + // Qty
      FormatFloat('0.00', FMtbSalesOrderItem.FieldByName('total_price').AsFloat).PadLeft(10) + #13#10;

    FMtbSalesOrderItem.Next;
  end;

  LCmdPrint := LCmdPrint + '----------------------------------------' + #13#10 + 'TOTAL:'.PadRight(30) +
    FormatFloat('0.00', FMtbSalesOrder.FieldByName('total_price').AsFloat).PadLeft(10) + #13#10#13#10 +

    '***** THIS IS NOT A TAX DOC *****' + #13#10#13#10 + #13#10#13#10#13#10#13#10 +

    #29#86#1; // Cut Paper

//  Printer.BeginDoc;
//  Printer.Write(LCmdPrint);
//  Printer.EndDoc;
end;

end.
