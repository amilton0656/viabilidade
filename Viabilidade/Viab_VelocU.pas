unit Viab_VelocU;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, GCC_Padrao_Cad, DB, ZAbstractRODataset, ZAbstractDataset, ZDataset,
  ImgList, ExtCtrls, StdCtrls, ComCtrls, ToolWin, Mask, JvExMask, JvToolEdit,
  JvBaseEdits, JvDBControls, JvExControls, JvDBLookup, DBCtrls, Buttons;

type
  TViab_Veloc = class(TGCC_Padrao_Cadastro)
    Panel1: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    ed_Perc: TDBEdit;
    DBEdit2: TDBEdit;
    DBEdit3: TDBEdit;
    Label5: TLabel;
    qryCadastroid_veloc: TIntegerField;
    qryCadastroveloc_perc: TFloatField;
    qryCadastroveloc_qtde: TIntegerField;
    qryCadastroveloc_inicio: TIntegerField;
    qryCadastroid_estudo: TIntegerField;
    qryCadastroid_veloc_etapa: TIntegerField;
    qryCadastrousu_inc_usuario: TIntegerField;
    qryCadastrousu_inc_data: TDateField;
    qryCadastrousu_inc_hora: TTimeField;
    qryCadastrousu_alt_usuario: TIntegerField;
    qryCadastrousu_alt_data: TDateField;
    qryCadastrousu_alt_hora: TTimeField;
    qryCadastroid_paramvendas: TIntegerField;
    JvDBLookupCombo1: TJvDBLookupCombo;
    qryCadastroagrupamento: TIntegerField;
    DBEdit1: TDBEdit;
    qryCadastroTABELA: TStringField;
    procedure btn_NovoClick(Sender: TObject);
    procedure btn_MostraEmpreendClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure qryCadastroBeforePost(DataSet: TDataSet);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Viab_Veloc: TViab_Veloc;

implementation

uses GCC_Variaveis,
  Viab_EmpreendU, Viab_EstudoU, Viab_ParamVendasU;

{$R *.dfm}

procedure TViab_Veloc.btn_MostraEmpreendClick(Sender: TObject);
begin
  {Application.CreateForm(TViab_Agrupamentos_Mostrar,Viab_Agrupamentos_Mostrar);
  Viab_Agrupamentos_Mostrar.ShowModal;
  Viab_Agrupamentos_Mostrar.Free; }
end;

procedure TViab_Veloc.btn_NovoClick(Sender: TObject);
begin
  inherited;

  {Viab_Config_Agrupamentos.qryCadastro.First;
  Look02.KeyValue :=
  Viab_Config_Agrupamentos.qryCadastro.FieldByName('ID_AGRUPAMENTO').AsString;}

end;

procedure TViab_Veloc.FormActivate(Sender: TObject);
begin
  Viab_Veloc.Left := Viab_Estudo.Left + 335;
  Viab_Veloc.Top := Viab_Estudo.Top + 365;

end;

procedure TViab_Veloc.FormShow(Sender: TObject);
begin
  pos_top := pos_top + pos_top_incr;
  pos_left := pos_left + pos_left_incr;

  //MudaFoco;

  if (qryCadastro.RecordCount > 0) then Hab_Navegar
  else  begin
          Desabilitar;
          btn_Novo.Enabled := True;
        end;

  //barra.Panels[0].Text := S_USUARIO;

  salvarx.Caption := '';
  salvarx.Visible := False;

end;

procedure TViab_Veloc.qryCadastroBeforePost(DataSet: TDataSet);
begin
  inherited;

  qryCadastro.FieldByName('ID_ESTUDO').AsInteger :=
  Viab_Estudo.qryCadastro.FieldByName('ID_ESTUDO').AsInteger;

end;

end.
