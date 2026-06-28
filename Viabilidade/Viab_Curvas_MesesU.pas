unit Viab_Curvas_MesesU;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, GCC_Padrao_Cad, DB, Grids, DBGrids, ZAbstractRODataset,
  ZAbstractDataset, ZDataset, ImgList, ExtCtrls, StdCtrls, ComCtrls, ToolWin,
  DBCtrls, JvExMask, JvToolEdit, JvBaseEdits, JvDBControls, Mask;

type
  TViab_Curvas_Meses = class(TGCC_Padrao_Cadastro)
    GRID: TDBGrid;
    GroupBox1: TGroupBox;
    DBText1: TDBText;
    Label1: TLabel;
    ed_Mes: TDBEdit;
    Label2: TLabel;
    DBEdit2: TDBEdit;
    Button1: TButton;
    totalx: TLabel;
    qryCadastroid_curva_mes: TIntegerField;
    qryCadastrocurva_mes: TIntegerField;
    qryCadastrocurva_perc: TFloatField;
    qryCadastroid_curva: TIntegerField;
    qryCadastrousu_inc_usuario: TIntegerField;
    qryCadastrousu_inc_data: TDateField;
    qryCadastrousu_inc_hora: TTimeField;
    qryCadastrousu_alt_usuario: TIntegerField;
    qryCadastrousu_alt_data: TDateField;
    qryCadastrousu_alt_hora: TTimeField;
    procedure btn_ExcluirClick(Sender: TObject);
    procedure btn_SalvarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure DBEdit2KeyPress(Sender: TObject; var Key: Char);
    procedure ed_MesKeyPress(Sender: TObject; var Key: Char);
    procedure Button1Click(Sender: TObject);
    procedure GRIDDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure qryCadastroBeforePost(DataSet: TDataSet);
    procedure Soma;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Viab_Curvas_Meses: TViab_Curvas_Meses;

implementation

uses Viab_CurvasU, Viab_ConstruU;

{$R *.dfm}

procedure TViab_Curvas_Meses.btn_ExcluirClick(Sender: TObject);
begin
  inherited;
  Soma;
end;

procedure TViab_Curvas_Meses.btn_SalvarClick(Sender: TObject);
begin
  inherited;
  Soma;
end;

procedure TViab_Curvas_Meses.Button1Click(Sender: TObject);
begin
  btn_Salvar.Click;
  btn_Novo.Click;
  //ed_Mes.SetFocus
end;

procedure TViab_Curvas_Meses.DBEdit2KeyPress(Sender: TObject;
  var Key: Char);
begin
  If key = #13 then
    begin
      btn_Salvar.Click;
      btn_Novo.Click;
    end;
end;

procedure TViab_Curvas_Meses.ed_MesKeyPress(Sender: TObject; var Key: Char);
begin
  If key = #13 then
       begin
         key := #0;
         Perform(Wm_NextDlgCtl,0,0);
       end;
end;

procedure TViab_Curvas_Meses.FormShow(Sender: TObject);
begin
  inherited;
  Soma;
end;

procedure TViab_Curvas_Meses.GRIDDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn; State: TGridDrawState);
begin
  ShowScrollBar(GRID.Handle,SB_HORZ,False);
  ShowScrollBar(GRID.Handle,SB_VERT,True);

end;

procedure TViab_Curvas_Meses.qryCadastroBeforePost(DataSet: TDataSet);
begin
  inherited;
  qryCadastro.FieldByName('ID_CURVA').AsInteger :=
  Viab_Curvas.qryCadastro.FieldByName('ID_CURVA').AsInteger;

end;

procedure TViab_Curvas_Meses.Soma;
var
  total : Real;
begin
  with qryAuxiliar do
    begin
      Close;
      SQL.Clear;
      SQL.Add('select * from VIAB_CURVAS_MESES where ID_CURVA = :ID_CURVA');
      ParamByName('ID_CURVA').AsInteger := Viab_Curvas.qryCadastro.FieldByName('ID_CURVA').AsInteger;
      Open;
      First;
      total := 0;
      while not EOF do
        begin
          total := total + FieldByName('CURVA_PERC').AsFloat;
          Next;
        end;
    end;
  totalx.Caption := FormatFloat('#,0.00',total);
end;

end.
