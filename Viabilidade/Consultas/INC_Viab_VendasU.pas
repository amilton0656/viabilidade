unit INC_Viab_VendasU;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DBClient, Grids, DBGrids, DB;

type
  TINC_Viab_Vendas = class(TForm)
    DS: TDataSource;
    GRID: TDBGrid;
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  INC_Viab_Vendas: TINC_Viab_Vendas;

implementation

uses Viab_EstudoU, VIAB_Rotinas, GCC_Variaveis;

{$R *.dfm}

procedure TINC_Viab_Vendas.FormShow(Sender: TObject);
var
  CDS : TClientDataSet;
  I : Integer;
begin
CDS := TClientDataSet.Create(nil);
CDS.FieldDefs.Clear;
CDS.FieldDefs.Add('mesy' , ftInteger);
CDS.FieldDefs.Add('mesx' , ftString,40,false);
CDS.FieldDefs.Add('valor' , ftString,40,false);
CDS.CreateDataSet;

DS.DataSet := CDS;

  with GRID do
    begin
      Columns.Add;
      Columns[0].FieldName:='mesy';
      Columns[0].Title.Caption:='mesy';
      Columns[0].Width := 40;

      Columns.Add;
      Columns[1].FieldName:='mesx';
      Columns[1].Title.Caption:='mesx';
      Columns[1].Width := 80;

      Columns.Add;
      Columns[2].FieldName:='valor';
      Columns[2].Title.Caption:='valor';
      Columns[2].Width := 100;

   end;

for I := 0 to tam_Fluxo_Fin do
  begin
    with CDS do
      begin
        append;
        FieldByName('mesy').AsInteger := I;
        FieldByName('mesx').AsString := Fluxo_Fin[0,I].mex;
        FieldByName('valor').AsString := FormatFloat('#,0.00',Fluxo_Fin[8,I].valor);
        Post;
      end;
  end;



end;

end.
