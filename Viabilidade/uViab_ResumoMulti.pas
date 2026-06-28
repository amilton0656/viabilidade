unit uViab_ResumoMulti;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPadraoSimples, DB, Grids, DBGrids, JvExDBGrids, JvDBGrid,
  ZAbstractRODataset, ZAbstractDataset, ZDataset, StdCtrls;

type
  TViab_ResumoMulti = class(TPadraoSimples)
    qry: TZQuery;
    ds: TDataSource;
    GRID: TJvDBGrid;
    qryid_viab_empreend: TIntegerField;
    qrynome: TStringField;
    qryid_estudo: TIntegerField;
    qrydescricao: TStringField;
    Button1: TButton;
    Button2: TButton;
    procedure Button2Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Viab_ResumoMulti: TViab_ResumoMulti;

implementation

{$R *.dfm}

procedure TViab_ResumoMulti.Button1Click(Sender: TObject);
var
  I : Integer;
begin
  Modalresult := MROK;

//  if GRID.SelectedRows.Count > 0 then
//    with GRID.DataSource.DataSet do
//      for I := 0 to GRID.SelectedRows.Count-1 do
//        begin
//          GotoBookmark(Pointer(GRID.SelectedRows.Items[I]));
//
//          Showmessage(qryID_ESTUDO.AsString);
//        end;
end;

procedure TViab_ResumoMulti.Button2Click(Sender: TObject);
begin
  Close;

end;

procedure TViab_ResumoMulti.FormShow(Sender: TObject);
begin
  inherited;
  qry.Open;
end;

end.
