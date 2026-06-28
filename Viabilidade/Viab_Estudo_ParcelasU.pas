unit Viab_Estudo_ParcelasU;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBClient, Grids, DBGrids, Math;

type
  TViab_Estudo_Parcelas = class(TForm)
    GRID: TDBGrid;
    DS: TDataSource;
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    CDS : TClientDataSet;
  end;

var
  Viab_Estudo_Parcelas: TViab_Estudo_Parcelas;

implementation

uses VIAB_Rotinas, GCC_Rotinas, Viab_EstudoU;

{$R *.dfm}

procedure TViab_Estudo_Parcelas.FormShow(Sender: TObject);
var
  parcelas : Array of Real;
  I, tam, ato_q, parc_q, parc_a, ref_q, ref_i,
  fin_q, fin_a, ref_m, entrega : Integer;
  ato_v, parc_v, ref_v, cha_v, fin_v : Real;
  tipox : String;
begin
  CDS := TClientDataSet.Create(nil);

  with CDS do
    begin
      FieldDefs.Clear;
      FieldDefs.Add('mes',ftInteger);
      FieldDefs.Add('ato',ftFloat,0,false);
      FieldDefs.Add('parc',ftFloat,0,false);
      FieldDefs.Add('ref',ftFloat,0,false);
      FieldDefs.Add('cha',ftFloat,0,false);
      FieldDefs.Add('fin',ftFloat,0,false);
      CreateDataSet;
      Open;
      EmptyDataSet;
    end;
  {
  TNumericField(CDS.FieldByName('ato')).displayFormat := '#,0.00';
  ato_q := StrToInt(Viab_Estudo.ato_qtde.Text);
  ato_v := Preco_Medio_Unid * STF(Viab_Estudo.ato_perc.Text) / 100;
  if ato_q > 1 then ato_v := ato_v / ato_q;

  parc_q := StrToInt(Viab_Estudo.parc_qtde.Text);
  parc_v := Preco_Medio_Unid * STF(Viab_Estudo.parc_perc.Text) / 100;
  if parc_q > 1 then parc_v := parc_v / parc_q;
  parc_a := StrToInt(Viab_Estudo.parc_apos.Text);

  ref_q := StrToInt(Viab_Estudo.ref_qtde.Text);
  ref_v := Preco_Medio_Unid * STF(Viab_Estudo.ref_perc.Text) / 100;
  if ref_q > 1 then ref_v := ref_v / ref_q;
  ref_i := StrToInt(Viab_Estudo.ref_interv.Text);

  cha_v := Preco_Medio_Unid * STF(Viab_Estudo.cha_perc.Text) / 100;

  fin_q := StrToInt(Viab_Estudo.fin_qtde.Text);
  fin_v := Preco_Medio_Unid * STF(Viab_Estudo.fin_perc.Text) / 100;
  if fin_q > 1 then fin_v := fin_v / fin_q;
  fin_a := StrToInt(Viab_Estudo.fin_apos.Text);
  }
  entrega := VB_Inicio_Construcao + VB_Tempo_Construcao - 1;
  tam := ato_q;
  tam := MAX(tam,parc_q + parc_a);
  tam := MAX(tam,(ref_q * ref_i));
  tam := MAX(tam,fin_q + fin_a + entrega);
  SetLength(parcelas,Round(tam));
  for I := 0 to Length(parcelas) - 1 do parcelas[I] := 0;
  for I := 1 to ato_q do parcelas[I] := parcelas[I] + ato_v;
  for I := 1 to parc_q do parcelas[I + parc_a] := parcelas[I + parc_a] + parc_v;

  for I := 1 to ref_q do parcelas[I * ref_i] := parcelas[I * ref_i] + ref_v;

  parcelas[entrega] := parcelas[entrega] + cha_v;

  for I := 1 to fin_q do parcelas[I + entrega + fin_a - 1] := parcelas[I + entrega + fin_a - 1] + fin_v;


  with CDS do
    begin
      for I := 1 to Length(parcelas) - 1 do
        begin
          Append;
          FieldByName('mes').AsInteger := I;
          FieldByName('ato').AsFloat := parcelas[I];
          Post;
        end;
    end;
  DS.DataSet := CDS;
  CDS.First;

end;

end.
