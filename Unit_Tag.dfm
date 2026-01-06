object FormTag: TFormTag
  Left = 0
  Top = 0
  Caption = 'FormTag'
  ClientHeight = 393
  ClientWidth = 453
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  TextHeight = 15
  object LblId: TLabel
    Left = 32
    Top = 32
    Width = 10
    Height = 15
    Caption = 'Id'
  end
  object LblType: TLabel
    Left = 32
    Top = 69
    Width = 25
    Height = 15
    Caption = 'Type'
  end
  object LblName: TLabel
    Left = 32
    Top = 108
    Width = 32
    Height = 15
    Caption = 'Name'
  end
  object LblNumber: TLabel
    Left = 32
    Top = 144
    Width = 77
    Height = 15
    Caption = 'Number/Code'
  end
  object LblDescription: TLabel
    Left = 32
    Top = 176
    Width = 60
    Height = 15
    Caption = 'Description'
  end
  object DBTxtId: TDBText
    Left = 126
    Top = 34
    Width = 65
    Height = 17
    DataField = 'id'
    DataSource = FormTagSearch.DscTag
  end
  object LblStatus: TLabel
    Left = 32
    Top = 317
    Width = 32
    Height = 15
    Caption = 'Status'
  end
  object DBEdtName: TDBEdit
    Left = 128
    Top = 104
    Width = 297
    Height = 23
    DataField = 'name'
    DataSource = FormTagSearch.DscTag
    TabOrder = 1
  end
  object DBEdtNumber: TDBEdit
    Left = 128
    Top = 141
    Width = 297
    Height = 23
    DataField = 'number'
    DataSource = FormTagSearch.DscTag
    TabOrder = 2
  end
  object DBMemDescription: TDBMemo
    Left = 128
    Top = 176
    Width = 297
    Height = 124
    DataField = 'description'
    DataSource = FormTagSearch.DscTag
    TabOrder = 3
  end
  object BtnRefresh: TButton
    Left = 350
    Top = 28
    Width = 75
    Height = 25
    Caption = 'Refresh'
    TabOrder = 5
    OnClick = BtnRefreshClick
  end
  object BtnSave: TButton
    Left = 128
    Top = 352
    Width = 75
    Height = 25
    Caption = 'Save'
    TabOrder = 6
    OnClick = BtnSaveClick
  end
  object BtnDelete: TButton
    Left = 240
    Top = 352
    Width = 75
    Height = 25
    Caption = 'Delete'
    TabOrder = 7
    OnClick = BtnDeleteClick
  end
  object BtnClose: TButton
    Left = 350
    Top = 352
    Width = 75
    Height = 25
    Caption = 'Close'
    TabOrder = 8
    OnClick = BtnCloseClick
  end
  object DBCbxType: TDBComboBox
    Left = 126
    Top = 66
    Width = 299
    Height = 23
    Style = csDropDownList
    DataField = 'tag_type'
    DataSource = FormTagSearch.DscTag
    Items.Strings = (
      'Table'
      'Command'
      'Other')
    TabOrder = 0
  end
  object DBCbxStatus: TDBComboBox
    Left = 128
    Top = 314
    Width = 139
    Height = 23
    Style = csDropDownList
    DataField = 'status'
    DataSource = FormTagSearch.DscTag
    Items.Strings = (
      'Active'
      'Inactive')
    TabOrder = 4
  end
end
