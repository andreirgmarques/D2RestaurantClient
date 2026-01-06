object FormTagSearch: TFormTagSearch
  Left = 0
  Top = 0
  Caption = 'FormTagSearch'
  ClientHeight = 528
  ClientWidth = 906
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  TextHeight = 15
  object BtnLoad: TButton
    Left = 16
    Top = 24
    Width = 75
    Height = 25
    Caption = 'Load'
    TabOrder = 0
    OnClick = BtnLoadClick
  end
  object BtnNew: TButton
    Left = 104
    Top = 24
    Width = 75
    Height = 25
    Caption = 'New'
    TabOrder = 1
    OnClick = BtnNewClick
  end
  object BtnEdit: TButton
    Left = 192
    Top = 24
    Width = 75
    Height = 25
    Caption = 'Edit'
    TabOrder = 2
    OnClick = BtnEditClick
  end
  object BtnDelete: TButton
    Left = 280
    Top = 24
    Width = 75
    Height = 25
    Caption = 'Delete'
    TabOrder = 3
    OnClick = BtnDeleteClick
  end
  object DbgTag: TDBGrid
    Left = 16
    Top = 63
    Width = 865
    Height = 434
    DataSource = DscTag
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit, dgTitleClick, dgTitleHotTrack]
    TabOrder = 4
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = 'Segoe UI'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'name'
        Title.Caption = 'Tag Name'
        Width = 300
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'tag_type'
        Title.Caption = 'Type'
        Width = 100
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'number'
        Title.Caption = 'Number/Code'
        Width = 100
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'status'
        Title.Caption = 'Status'
        Width = 100
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'description'
        Title.Caption = 'Description'
        Width = 220
        Visible = True
      end>
  end
  object DscTag: TDataSource
    DataSet = MtbTag
    Left = 416
    Top = 96
  end
  object MtbTag: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 472
    Top = 96
    object MtbTagid: TIntegerField
      FieldName = 'id'
    end
    object MtbTagid_account: TIntegerField
      FieldName = 'id_account'
    end
    object MtbTagtag_type: TStringField
      FieldName = 'tag_type'
    end
    object MtbTagname: TStringField
      FieldName = 'name'
      Size = 50
    end
    object MtbTagnumber: TStringField
      FieldName = 'number'
      Size = 50
    end
    object MtbTagdescription: TStringField
      FieldName = 'description'
      Size = 200
    end
    object MtbTagstatus: TStringField
      FieldName = 'status'
    end
  end
end
