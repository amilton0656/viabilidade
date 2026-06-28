unit Viab_ParamVendasU;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, GCC_Padrao_Cad, DB, ZAbstractRODataset, ZAbstractDataset, ZDataset,
  ImgList, ExtCtrls, StdCtrls, ComCtrls, ToolWin, DBCtrls, JvDBCheckBox, Mask,
  Buttons, ComObj;

type
  TViab_ParamVendas = class(TGCC_Padrao_Cadastro)
    Label1: TLabel;
    Label3: TLabel;
    Label7: TLabel;
    Label11: TLabel;
    Label15: TLabel;
    Label17: TLabel;
    Label21: TLabel;
    Label25: TLabel;
    Label26: TLabel;
    Label33: TLabel;
    DBEdit1: TDBEdit;
    GroupBox1: TGroupBox;
    Label4: TLabel;
    Label5: TLabel;
    ato_perc: TDBEdit;
    DBEdit4: TDBEdit;
    GroupBox2: TGroupBox;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    parc_perc: TDBEdit;
    DBEdit6: TDBEdit;
    DBEdit7: TDBEdit;
    GroupBox3: TGroupBox;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    ref_perc: TDBEdit;
    DBEdit9: TDBEdit;
    DBEdit10: TDBEdit;
    GroupBox4: TGroupBox;
    Label16: TLabel;
    cha_perc: TDBEdit;
    GroupBox5: TGroupBox;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    fin1_perc: TDBEdit;
    DBEdit13: TDBEdit;
    DBEdit14: TDBEdit;
    GroupBox6: TGroupBox;
    Label22: TLabel;
    Label23: TLabel;
    Label27: TLabel;
    fin2_perc: TDBEdit;
    DBEdit16: TDBEdit;
    DBEdit17: TDBEdit;
    GroupBox7: TGroupBox;
    totalx: TLabel;
    Label28: TLabel;
    Label29: TLabel;
    financiamentox: TLabel;
    Label31: TLabel;
    poupancax: TLabel;
    qryCadastroid_paramvendas: TIntegerField;
    qryCadastroato_perc: TFloatField;
    qryCadastroato_qtde: TIntegerField;
    qryCadastroparc_perc: TFloatField;
    qryCadastroparc_qtde: TIntegerField;
    qryCadastroparc_apos: TIntegerField;
    qryCadastroref_perc: TFloatField;
    qryCadastroref_qtde: TIntegerField;
    qryCadastroref_interv: TIntegerField;
    qryCadastrocha_perc: TFloatField;
    qryCadastrocha_apos: TIntegerField;
    qryCadastrofin_parc_perc: TFloatField;
    qryCadastrofin_parc_qtde: TIntegerField;
    qryCadastrofin_parc_apos: TIntegerField;
    qryCadastrofin_ref_perc: TFloatField;
    qryCadastrofin_ref_qtde: TIntegerField;
    qryCadastrofin_ref_interv: TIntegerField;
    qryCadastroid_estudo: TIntegerField;
    qryCadastrousu_inc_usuario: TIntegerField;
    qryCadastrousu_inc_data: TDateField;
    qryCadastrousu_inc_hora: TTimeField;
    qryCadastrousu_alt_usuario: TIntegerField;
    qryCadastrousu_alt_data: TDateField;
    qryCadastrousu_alt_hora: TTimeField;
    GroupBox8: TGroupBox;
    Label6: TLabel;
    Label24: TLabel;
    Label30: TLabel;
    btn_exportar: TButton;
    btn_importar: TButton;
    btn_Tab_Vendas: TButton;
    qryCadastroreferencia: TIntegerField;
    qryCadastropreco_venda: TIntegerField;
    DBRadioGroup1: TDBRadioGroup;
    DBRadioGroup2: TDBRadioGroup;
    Label35: TLabel;
    Label36: TLabel;
    qryCadastrotipo_financiamento: TIntegerField;
    DBEdit2: TDBEdit;
    Label2: TLabel;
    Label32: TLabel;
    Label34: TLabel;
    qryCadastrodescricao: TStringField;
    procedure btn_Tab_VendasClick(Sender: TObject);
    procedure btn_exportarClick(Sender: TObject);
    procedure btn_importarClick(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure fin2_percKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure fin1_percKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cha_percKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure ref_percKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure parc_percKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ato_percKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btn_UltimoClick(Sender: TObject);
    procedure btn_ProximoClick(Sender: TObject);
    procedure btn_AnteriorClick(Sender: TObject);
    procedure btn_PrimeiroClick(Sender: TObject);
    procedure btn_ExcluirClick(Sender: TObject);
    procedure btn_SalvarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure qryCadastroBeforePost(DataSet: TDataSet);
    procedure Soma;
    procedure Abrir_Arquivo;
    procedure Simulador(tipo : Integer; caminho : String);
    procedure Simula_871(tipo : Integer; caminho : String);
    procedure Simula_872(tipo : Integer; caminho : String);
    procedure Simula_873(tipo : Integer; caminho : String);
    procedure Simula_876(tipo : Integer; caminho : String);
    procedure Simula_878(tipo : Integer; caminho : String);
    procedure Simula_885(tipo : Integer; caminho : String);
    procedure Simula_881(tipo : Integer; caminho : String);
    procedure Simula_886(tipo : Integer; caminho : String);
    procedure Simula_889(tipo : Integer; caminho : String);
  private
    { Private declarations }
  public
    { Public declarations }
      poup, financ : Real;
      caminho : String;
      Planilha : OLEvariant;
  end;

var
  Viab_ParamVendas: TViab_ParamVendas;

implementation

uses Viab_EstudoU, GCC_Rotinas, Viab_EmpreendU, GCC_Variaveis, Simulacao_872,
  Simulacao_876, Tabela_000, Simulacao_871, Simulacao_878, Simulacao_873,
  Simulacao_885, Simulacao_881, Simulacao_886, Simulacao_889;

{$R *.dfm}

procedure TViab_ParamVendas.ato_percKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  Soma;
end;

procedure TViab_ParamVendas.btn_AnteriorClick(Sender: TObject);
begin
  inherited;
  Soma;
end;

procedure TViab_ParamVendas.btn_ExcluirClick(Sender: TObject);
begin
  inherited;
  Soma;
end;

procedure TViab_ParamVendas.btn_exportarClick(Sender: TObject);
begin
  Simulador(1,'');
  
end;

procedure TViab_ParamVendas.btn_importarClick(Sender: TObject);
begin
  //exit;
  Abrir_Arquivo;

end;

procedure TViab_ParamVendas.btn_PrimeiroClick(Sender: TObject);
begin
  inherited;
  Soma;
end;

procedure TViab_ParamVendas.btn_ProximoClick(Sender: TObject);
begin
  inherited;
  Soma;
end;

procedure TViab_ParamVendas.btn_SalvarClick(Sender: TObject);
begin
  Soma;
  if not ((poup + financ) = 100)  then
    begin
      ShowMessage('Total dos Percentuais está diferente de 100 %.');
      ato_perc.SetFocus;
      Exit;
    end;
  
  inherited;
  Soma;
end;

procedure TViab_ParamVendas.btn_Tab_VendasClick(Sender: TObject);
var
  tabela : TTabela_000;
begin
  tabela := TTabela_000.Create;
  with tabela do
    begin
      tipo_tabela := 3;
      id_parametro:= qryCadastro.FieldByName('ID_PARAMVENDAS').AsInteger;
      Imprimir;
      
    end;
   FreeAndNil(tabela);
end;

procedure TViab_ParamVendas.btn_UltimoClick(Sender: TObject);
begin
  inherited;
  Soma;
end;

procedure TViab_ParamVendas.cha_percKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  Soma;
end;

procedure TViab_ParamVendas.fin1_percKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  Soma;
end;

procedure TViab_ParamVendas.fin2_percKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  Soma;
end;

procedure TViab_ParamVendas.FormShow(Sender: TObject);
begin
  inherited;
  Soma;
end;

procedure TViab_ParamVendas.parc_percKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  Soma;
end;

procedure TViab_ParamVendas.qryCadastroBeforePost(DataSet: TDataSet);
var
  refer : Integer;
begin
  inherited;
  qryCadastro.FieldByName('ID_ESTUDO').AsInteger :=
  Viab_Estudo.qryCadastro.FieldByName('ID_ESTUDO').AsInteger;

  if qryCadastro.state = dsInsert then
    begin
      refer := autoincremento(qryCadastro.Fields[24].FieldName,Tabelax);
      qryCadastro.Fields[24].AsInteger := refer;
    end;
end;

procedure TViab_ParamVendas.ref_percKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  Soma;
end;

procedure TViab_ParamVendas.Soma;
begin
  poup := STF(ato_perc.Text) +
          STF(parc_perc.Text) +
          STF(ref_perc.Text) +
          STF(cha_perc.Text);
  financ := STF(fin1_perc.Text) +
          STF(fin2_perc.Text);

  poupancax.Caption := FormatFloat('#,0.00',poup);
  financiamentox.Caption := FormatFloat('#,0.00',financ);
  totalx.Caption := FormatFloat('#,0.00',poup + financ);
end;

procedure TViab_ParamVendas.SpeedButton1Click(Sender: TObject);
begin
  Abrir_Arquivo;
end;

procedure TViab_ParamVendas.Abrir_Arquivo;
var
  openDialog : TOpenDialog;
begin
  openDialog := TOpenDialog.Create(self);
  //openDialog.InitialDir := GetCurrentDir;
  openDialog.Filter :=
    'Delphi project files|*.xls|Delphi pascal files|*.xls';
  if openDialog.Execute then caminho := openDialog.FileName
  else caminho := '';
  openDialog.Free;

  if caminho = '' then exit;
  Simulador(2,caminho);




end;



procedure TViab_ParamVendas.Simulador(tipo : Integer; caminho : String);
var
  id_empreendimento : Integer;
begin
  inherited;
  id_empreendimento := Viab_Empreend.qryCadastro.FieldByName('ID_EMPREENDIMENTO').AsInteger;
  case id_empreendimento of
    1 : Simula_873(tipo,caminho); // PUNTA RES
//    2 : Simula_877(tipo,caminho); // PUNTA MALL
    4 : Simula_872(tipo,caminho); // GAIA
    5 : Simula_876(tipo,caminho); // CITY
    15 : Simula_871(tipo,caminho); // URBAN
    16 : Simula_878(tipo,caminho); // ESTREITO
    30 : Simula_885(tipo,caminho); // porto mare
    39 : Simula_881(tipo,caminho); // vivaz
    42 : Simula_886(tipo,caminho); // DALVA
    43 : Simula_889(tipo,caminho); // p demoro
    end;
end;

procedure TViab_ParamVendas.Simula_872(tipo : Integer; caminho : String);
var
  tabela : Simulacao_872_Simula;
begin
  tabela := Simulacao_872_Simula.Create;
  if tipo = 1 then tabela.Exportar
  else
    begin
      tabela.Importar(caminho);
    end;
  tabela.Free;

end;

procedure TViab_ParamVendas.Simula_873(tipo : Integer; caminho : String);
var
  tabela : Simulacao_873_Simula;
begin
  tabela := Simulacao_873_Simula.Create;
  if tipo = 1 then tabela.Exportar
  else
    begin
      tabela.Importar(caminho);
    end;
  tabela.Free;

end;

procedure TViab_ParamVendas.Simula_876(tipo : Integer; caminho : String);
var
  tabela : Simulacao_876_Simula;
begin
  tabela := Simulacao_876_Simula.Create;
  if tipo = 1 then tabela.Exportar
  else
    begin
      tabela.Importar(caminho);
    end;
  tabela.Free;

end;

procedure TViab_ParamVendas.Simula_871(tipo : Integer; caminho : String);
var
  tabela : Simulacao_871_Simula;
begin

  tabela := Simulacao_871_Simula.Create;
  if tipo = 1 then tabela.Exportar
  else
    begin
      tabela.Importar(caminho);
    end;
  tabela.Free;

end;

procedure TViab_ParamVendas.Simula_878(tipo : Integer; caminho : String);
var
  tabela : Simulacao_878_Simula;
begin

  tabela := Simulacao_878_Simula.Create;
  if tipo = 1 then tabela.Exportar
  else
    begin
      tabela.Importar(caminho);
    end;
  tabela.Free;

end;

procedure TViab_ParamVendas.Simula_885(tipo : Integer; caminho : String);
var
  tabela : Simulacao_885_Simula;
begin

  tabela := Simulacao_885_Simula.Create;
  if tipo = 1 then tabela.Exportar
  else
    begin
      tabela.Importar(caminho);
    end;
  tabela.Free;

end;

procedure TViab_ParamVendas.Simula_881(tipo : Integer; caminho : String);
var
  tabela : Simulacao_881_Simula;
begin

  tabela := Simulacao_881_Simula.Create;
  if tipo = 1 then tabela.Exportar
  else
    begin
      tabela.Importar(caminho);
    end;
  tabela.Free;

end;

procedure TViab_ParamVendas.Simula_886(tipo : Integer; caminho : String);
var
  tabela : Simulacao_886_Simula;
begin

  tabela := Simulacao_886_Simula.Create;
  if tipo = 1 then tabela.Exportar
  else
    begin
      tabela.Importar(caminho);
    end;
  tabela.Free;

end;

procedure TViab_ParamVendas.Simula_889(tipo : Integer; caminho : String);
var
  tabela : Simulacao_889_Simula;
begin

  tabela := Simulacao_889_Simula.Create;
  if tipo = 1 then tabela.Exportar
  else
    begin
      tabela.Importar(caminho);
    end;
  tabela.Free;

end;

end.
