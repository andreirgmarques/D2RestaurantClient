object FormMain: TFormMain
  Left = 0
  Top = 0
  Caption = 'FormMain'
  ClientHeight = 558
  ClientWidth = 839
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  TextHeight = 15
  object DbgSalesOrderPreparing: TDBGrid
    Left = 24
    Top = 152
    Width = 785
    Height = 289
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
    Top = 121
    Width = 75
    Height = 25
    Caption = 'Load'
    TabOrder = 1
    OnClick = BtnLoadClick
  end
  object DscSalesOrderPreparing: TDataSource
    DataSet = MtbSalesOrderPreparing
    Left = 168
    Top = 184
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
    Top = 184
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
end
