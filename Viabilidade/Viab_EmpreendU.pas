unit Viab_EmpreendU;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, GCC_Padrao_Cad, Buttons, DB, StdCtrls, DBCtrls, Mask, ComCtrls,
  ZAbstractRODataset, ZAbstractDataset, ZDataset, ImgList, ExtCtrls, ToolWin,
  Grids, DBGrids, JvExMask, JvToolEdit, JvBaseEdits, JvDBControls, JvExControls,
  JvDBLookup;

type
  TViab_Empreend = class(TGCC_Padrao_Cadastro)
    Label1: TLabel;
    Label2: TLabel;
    Nome: TDBEdit;
    DBMemo1: TDBMemo;
    qryCadastroid_viab_empreend: TIntegerField;
    qryCadastronome: TStringField;
    qryCadastrodescricao: TStringField;
    qryCadastrousu_inc_usuario: TIntegerField;
    qryCadastrousu_inc_data: TDateField;
    qryCadastrousu_inc_hora: TTimeField;
    qryCadastrousu_alt_usuario: TIntegerField;
    qryCadastrousu_alt_data: TDateField;
    qryCadastrousu_alt_hora: TTimeField;
    DBEdit3: TDBEdit;
    btn_MostrarEmpreend: TSpeedButton;
    Label3: TLabel;
    qryCadastroid_empreendimento: TIntegerField;
    qryEmpreendimentos: TZQuery;
    qryEmpreendimentosid_empreendimento: TIntegerField;
    qryEmpreendimentosnome: TStringField;
    qryCadastroEMPREENDIMENTO: TStringField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure btn_MostrarEmpreendClick(Sender: TObject);
    procedure btn_ExcluirClick(Sender: TObject);
    procedure btn_NovoClick(Sender: TObject);
    procedure btn_PesquisarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Viab_Empreend: TViab_Empreend;

implementation

uses Viab_EstudoU, GCC_Variaveis, LandBank_FotosU, LandBankU,
  EmpreendimentosU, uDataModule, uEmpreendimentos;

{$R *.dfm}

procedure TViab_Empreend.btn_MostrarEmpreendClick(Sender: TObject);
begin
  Mostrar01('Mostra Empreendimentos','NOME','Nome',450,Empreendimentos.dtsCadastro);
    qryCadastro.Edit;
    qryCadastro.FieldByName('ID_EMPREENDIMENTO').AsInteger :=
    Empreendimentos.qryCadastro.FieldByName('ID_EMPREENDIMENTO').AsInteger;
    btn_Salvar.Click;
end;

procedure TViab_Empreend.btn_NovoClick(Sender: TObject);
begin
  inherited;
  //qryCadastro.Fields[id_cod + 1].FocusControl;
  //LandBank.qryCadastro.First;
end;

procedure TViab_Empreend.btn_PesquisarClick(Sender: TObject);
begin
    Mostrar01('Mostra Empreendimentos','NOME','Nome',450,DS);
end;

procedure TViab_Empreend.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  qryEmpreendimentos.Close;
end;

procedure TViab_Empreend.FormShow(Sender: TObject);
begin
  qryEmpreendimentos.Open;

end;

procedure TViab_Empreend.btn_ExcluirClick(Sender: TObject);
begin
  with qryAuxiliar do
    begin
      Close;
      SQL.Clear;
      SQL.Add('select * from Viab_Estudos where ID_VIAB_EMPREEND = ' +
              qrycadastro.FieldByName('ID_VIAB_EMPREEND').AsString);
      Open;
      if RecordCount > 0 then
        begin
          ShowMessage('É necessario excluir o(s) Estudo(s).');
          Exit;
        end;
    end;
  inherited;

end;

end.
