object FormMain: TFormMain
  Left = 0
  Top = 0
  Caption = 'FormMain'
  ClientHeight = 501
  ClientWidth = 839
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Menu = MainMenu
  Position = poScreenCenter
  OnClose = FormClose
  TextHeight = 15
  object LblPrinter: TLabel
    Left = 24
    Top = 24
    Width = 38
    Height = 15
    Caption = 'Printer:'
  end
  object LblLastOrderId: TLabel
    Left = 416
    Top = 24
    Width = 70
    Height = 15
    Caption = 'Last Order Id:'
  end
  object LblUrlPanel: TLabel
    Left = 24
    Top = 63
    Width = 56
    Height = 15
    Caption = 'URL Panel:'
  end
  object LblCode: TLabel
    Left = 352
    Top = 63
    Width = 31
    Height = 15
    Caption = 'Code:'
  end
  object LblWebhook: TLabel
    Left = 24
    Top = 97
    Width = 54
    Height = 15
    Caption = 'Webhook:'
  end
  object DbgSalesOrderPreparing: TDBGrid
    Left = 24
    Top = 160
    Width = 785
    Height = 313
    DataSource = DscSalesOrderPreparing
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit, dgTitleClick, dgTitleHotTrack]
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = 'Segoe UI'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'id'
        Title.Caption = 'Id'
        Width = 50
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'date'
        Title.Caption = 'Date'
        Width = 100
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'tag_name'
        Title.Caption = 'Tag'
        Width = 250
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'total_qty'
        Title.Alignment = taCenter
        Title.Caption = 'Qty'
        Width = 60
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'total_price'
        Title.Alignment = taRightJustify
        Title.Caption = 'Total Price'
        Width = 80
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'status'
        Title.Caption = 'Status'
        Width = 90
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'description'
        Title.Caption = 'Description'
        Width = 250
        Visible = True
      end>
  end
  object BtnLoad: TButton
    Left = 24
    Top = 129
    Width = 75
    Height = 25
    Caption = 'Load'
    TabOrder = 1
    OnClick = BtnLoadClick
  end
  object CbxPrinters: TComboBox
    Left = 72
    Top = 21
    Width = 289
    Height = 23
    Style = csDropDownList
    TabOrder = 2
  end
  object EdtLastOrderId: TEdit
    Left = 497
    Top = 21
    Width = 199
    Height = 23
    CharCase = ecUpperCase
    TabOrder = 3
    Text = '0'
  end
  object BtnStartPrinter: TButton
    Left = 720
    Top = 20
    Width = 89
    Height = 25
    Caption = 'Start Printer'
    TabOrder = 4
    OnClick = BtnStartPrinterClick
  end
  object EdtUrlPanel: TEdit
    Left = 86
    Top = 58
    Width = 203
    Height = 23
    TabOrder = 5
    Text = 'http://localhost:8890'
  end
  object EdtCode: TEdit
    Left = 389
    Top = 58
    Width = 203
    Height = 23
    TabOrder = 6
  end
  object BtnParing: TButton
    Left = 656
    Top = 57
    Width = 89
    Height = 25
    Caption = 'Paring'
    TabOrder = 7
    OnClick = BtnParingClick
  end
  object EdtWebhook: TEdit
    Left = 86
    Top = 92
    Width = 506
    Height = 23
    TabStop = False
    Color = clBtnFace
    ReadOnly = True
    TabOrder = 8
  end
  object BtnSendInfoPanel: TButton
    Left = 112
    Top = 129
    Width = 113
    Height = 25
    Caption = 'Send Info Panel'
    TabOrder = 9
    OnClick = BtnSendInfoPanelClick
  end
  object DscSalesOrderPreparing: TDataSource
    DataSet = MtbSalesOrderPreparing
    Left = 168
    Top = 272
  end
  object MtbSalesOrderPreparing: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 240
    Top = 272
    object MtbSalesOrderPreparingid: TIntegerField
      FieldName = 'id'
    end
    object MtbSalesOrderPreparingid_account: TIntegerField
      FieldName = 'id_account'
    end
    object MtbSalesOrderPreparingid_user: TIntegerField
      FieldName = 'id_user'
    end
    object MtbSalesOrderPreparingid_tag: TIntegerField
      FieldName = 'id_tag'
    end
    object MtbSalesOrderPreparingtag_name: TStringField
      FieldName = 'tag_name'
      Size = 100
    end
    object MtbSalesOrderPreparingdate: TDateTimeField
      FieldName = 'date'
    end
    object MtbSalesOrderPreparingtotal_price: TFloatField
      FieldName = 'total_price'
    end
    object MtbSalesOrderPreparingtotal_qty: TFloatField
      FieldName = 'total_qty'
    end
    object MtbSalesOrderPreparingdescription: TStringField
      DisplayWidth = 200
      FieldName = 'description'
      Size = 200
    end
    object MtbSalesOrderPreparingstatus: TStringField
      FieldName = 'status'
      Size = 50
    end
  end
  object MtbPrinterSalesOrder: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 568
    Top = 272
    object IntegerField1: TIntegerField
      FieldName = 'id'
    end
    object IntegerField2: TIntegerField
      FieldName = 'id_account'
    end
    object IntegerField3: TIntegerField
      FieldName = 'id_user'
    end
    object IntegerField4: TIntegerField
      FieldName = 'id_tag'
    end
    object StringField1: TStringField
      FieldName = 'tag_name'
      Size = 100
    end
    object DateTimeField1: TDateTimeField
      FieldName = 'date'
    end
    object FloatField1: TFloatField
      FieldName = 'total_price'
    end
    object FloatField2: TFloatField
      FieldName = 'total_qty'
    end
    object StringField2: TStringField
      DisplayWidth = 200
      FieldName = 'description'
      Size = 200
    end
    object StringField3: TStringField
      FieldName = 'status'
      Size = 50
    end
  end
  object MtbPrinterSalesOrderItems: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 664
    Top = 272
    object IntegerField5: TIntegerField
      FieldName = 'id'
    end
    object IntegerField6: TIntegerField
      FieldName = 'id_account'
    end
    object MtbPrinterSalesOrderItemsid_sales_order: TIntegerField
      FieldName = 'id_sales_order'
    end
    object MtbPrinterSalesOrderItemsid_product: TIntegerField
      FieldName = 'id_product'
    end
    object MtbPrinterSalesOrderItemsproduct_name: TStringField
      FieldName = 'product_name'
      Size = 200
    end
    object MtbPrinterSalesOrderItemsid_product_category: TIntegerField
      FieldName = 'id_product_category'
    end
    object MtbPrinterSalesOrderItemsproduct_category_name: TStringField
      FieldName = 'product_category_name'
      Size = 100
    end
    object MtbPrinterSalesOrderItemsqty: TFloatField
      FieldName = 'qty'
    end
    object MtbPrinterSalesOrderItemsproduct_price: TFloatField
      FieldName = 'product_price'
    end
    object MtbPrinterSalesOrderItemstotal_price: TFloatField
      FieldName = 'total_price'
    end
    object MtbPrinterSalesOrderItemsdescription: TStringField
      FieldName = 'description'
      Size = 200
    end
  end
  object MainMenu: TMainMenu
    Left = 64
    Top = 272
    object ag1: TMenuItem
      Caption = 'Tag'
      OnClick = ag1Click
    end
    object ag2: TMenuItem
      Caption = 'Close'
      OnClick = ag2Click
    end
  end
end
