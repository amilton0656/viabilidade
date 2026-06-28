unit Viab_ConfigU;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, GCC_Padrao_Cad, DB, ZAbstractRODataset, ZAbstractDataset, ZDataset,
  ImgList, ExtCtrls, StdCtrls, ComCtrls, ToolWin, Mask, JvExMask, JvToolEdit,
  JvBaseEdits, JvDBControls, JvExControls, JvDBLookup, DBCtrls, JvDBCheckBox;

type
  TViab_Config = class(TGCC_Padrao_Cadastro)
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    ck01: TDBCheckBox;
    ck02: TDBCheckBox;
    Look03: TJvDBLookupCombo;
    qryCadastroTIPO: TStringField;
    Label10: TLabel;
    Label11: TLabel;
    Total: TDBEdit;
    DBEdit2: TDBEdit;
    DBEdit3: TDBEdit;
    DBEdit4: TDBEdit;
    DBEdit5: TDBEdit;
    DBEdit6: TDBEdit;
    qryCadastroid_config: TIntegerField;
    qryCadastroconfig_qtde_total: TFloatField;
    qryCadastroconfig_qtde_permu: TFloatField;
    qryCadastroconfig_qtde_imob: TFloatField;
    qryCadastroconfig_area_real: TFloatField;
    qryCadastroconfig_area_priv: TFloatField;
    qryCadastroconfig_valor_m2: TFloatField;
    qryCadastroconfig_fechado: TIntegerField;
    qryCadastroconfig_ge: TIntegerField;
    qryCadastroid_estudo: TIntegerField;
    qryCadastroid_tipo: TIntegerField;
    qryCadastrousu_inc_usuario: TIntegerField;
    qryCadastrousu_inc_data: TDateField;
    qryCadastrousu_inc_hora: TTimeField;
    qryCadastrousu_alt_usuario: TIntegerField;
    qryCadastrousu_alt_data: TDateField;
    qryCadastrousu_alt_hora: TTimeField;
    qryCadastroid_config_etapa: TIntegerField;
    qryCadastroagrupamento: TIntegerField;
    DBEdit1: TDBEdit;
    procedure btn_NovoClick(Sender: TObject);
    procedure btn_SalvarClick(Sender: TObject);
    procedure qryCadastroBeforePost(DataSet: TDataSet);
    procedure FormActivate(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Viab_Config: TViab_Config;

implementation

uses GCC_Variaveis, Viab_EstudoU, Viab_EmpreendU,  Viab_TiposU;

{$R *.dfm}

procedure TViab_Config.btn_NovoClick(Sender: TObject);
var
  I : Integer;
begin
  inherited;

  ck01.Checked := False;
  qryCadastro.FieldByName('CONFIG_FECHADO').AsInteger := 0;

  ck02.Checked := False;
  qryCadastro.FieldByName('CONFIG_GE').AsInteger := 0;

  {Viab_Config_Agrupamentos.qryCadastro.First;
  Look02.KeyValue :=
  Viab_Config_Agrupamentos.qryCadastro.FieldByName('ID_AGRUPAMENTO').AsString;}

  Viab_Tipos.qryCadastro.First;
  Look03.KeyValue :=
  Viab_Tipos.qryCadastro.FieldByName('ID_TIPO').AsString;

end;

procedure TViab_Config.btn_SalvarClick(Sender: TObject);
var
  total : Integer;
begin
  with qryCadastro do
    begin
      if (FieldByName('CONFIG_QTDE_PERMU').AsFloat +
         FieldByName('CONFIG_QTDE_imob').AsFloat) >
         FieldByName('CONFIG_QTDE_total').AsFloat
      then
        begin
          ShowMessage('Soma das PERMUTADAS e IMOBILIZADAS maior que o TOTAL.');
          Exit;
       end;
      
    end;
  if True then


  inherited;

end;

procedure TViab_Config.FormActivate(Sender: TObject);
begin
  Viab_Config.Left := Viab_Estudo.Left + 600;
  Viab_Config.Top := Viab_Estudo.Top + 135;

end;

procedure TViab_Config.FormShow(Sender: TObject);
begin
  pos_top := pos_top + pos_top_incr;
  pos_left := pos_left + pos_left_incr;

  //MudaFoco;

  if (qryCadastro.RecordCount > 0) then Hab_Navegar
  else  begin
          Desabilitar;
          btn_Novo.Enabled := True;
        end;

  salvarx.Caption := '';
  //barra.Panels[0].Text := S_USUARIO;

  salvarx.Caption := '';
  salvarx.Visible := False;

end;

procedure TViab_Config.qryCadastroBeforePost(DataSet: TDataSet);
begin
  inherited;

  qryCadastro.FieldByName('ID_ESTUDO').AsInteger :=
  Viab_Estudo.qryCadastro.FieldByName('ID_ESTUDO').AsInteger;

end;

end.
