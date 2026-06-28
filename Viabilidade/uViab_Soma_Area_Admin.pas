unit uViab_Soma_Area_Admin;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, StdCtrls, Buttons, RpCon, RpConDS, RpDefine, RpRave, ExtCtrls,
  ActnList, Math, DB, DBClient, ZDataSet;

type

 Mes_Rec = record
                mesy, mex : String;
                area, vl_m2 : Real;
                end;
 Emp_Rec = record
                id : Integer;
                nome : String;
                meses : Array of Mes_Rec;
                end;

  TViab_Soma_Area_Admin = Class

    public
    var
      area_total, vl_m2, vl_mes : Real;
      tamanho, tamanhoPeriodo, mes_inicio : Integer;
      periodo : Array of Emp_Rec;
      IdEmpreendimento, periodoEmpreendimento, seq : Integer;
      NomeEmpreendimento, dti : String;
      DataInicio, DataConclusao : TDateTime;

      procedure Montar(idEstudo : Integer);
      procedure IncluirEmpreendimento;

  end;

implementation

uses uDataModule, GCC_Rotinas;


{ Soma_Area_Admin_Class }



procedure TViab_Soma_Area_Admin.Montar(idEstudo: Integer);
var
  I, seq, tam_empreends, tam_per_emp,
  mm, aa : Integer;
  dtf, mex : String;
  inicio, fim : TDateTime;
  area : Real;
  qr : TZQuery;
begin
  qr := DM.getQuery;
  area_total := 0;
  with qr do
    begin
      inicio := Now;
      fim := Now;

      //calcula tamanho periodo do Estudo

      Close;
      SQL.Clear;
      SQL.Add('select * from VIAB_ESTUDOS where ID_ESTUDO = :ID_ESTUDO');
      ParamByName('ID_ESTUDO').AsInteger := IdEstudo;
      Open;
      if FieldByName('DT_BASE').AsString <> '' then
        begin
          DateSeparator := '/';
          ShortDateFormat := 'dd/mm/yyyy';
          inicio := MIN(inicio,StrToDate('01/' + FieldByName('DT_BASE').AsString));
          fim := MAX(fim,IncMonth(inicio,FieldByName('INICIO_CONSTRUCAO').AsInteger) +
                                         FieldByName('TEMPO_CONSTRUCAO').AsInteger - 1);
        end;

      //calcula tamanho da soma dos periodos dos Empreendimentos

      Close;
      SQL.Clear;
      SQL.Add('select * from EMPREENDIMENTOS where CUSTO_ADM = 1 ');
      SQL.Add(' order by ID_EMPREENDIMENTO');
      Open;
      First;
      tam_empreends := RecordCount + 1; //qtde de empreendimentos
      while not EOF do // inicio e fim do periodo total
        begin
          if FieldByName('DATA_INICIO').AsDateTime > 0 then
            inicio := MIN(inicio,FieldByName('DATA_INICIO').AsDateTime);
          if FieldByName('DATA_CONCLUSAO2').AsDateTime > 0 then
            fim := MAX(fim,FieldByName('DATA_CONCLUSAO2').AsDateTime);
          Next;
        end;
    end;



  DateSeparator := '/';
  ShortDateFormat := 'yyyymm';
  dti := DateToStr(inicio);
  dtf := DateToStr(fim);
  tamanhoPeriodo := Meses(StrToInt(dti),StrToInt(dtf));
  //
  SetLength(periodo,tam_empreends + 1);
  SetLength(periodo[0].meses,tamanhoPeriodo); // controle de meses
  //
  periodo[0].meses[0].mesy := dti;
  mm := StrToInt(Copy(dti,5,2)) - 1;
  aa := StrToInt(Copy(dti,1,4));
  for I := 0 to tamanhoPeriodo - 1 do   // monta meses aaaamm : string
    begin
      mm := mm + 1;
      if mm = 13 then
        begin
          mm := 1;
          aa := aa + 1;
        end;
      periodo[0].meses[I].mesy := IntToStr((aa * 100) + mm);
      mex := IntToStr((aa * 100) + mm);
      mex := Copy(mex,5,2) + '/' + Copy(mex,1,4);
      periodo[0].meses[I].mex := mex;
      periodo[0].meses[I].area := 0;
    end;

    //
  seq := 0;
  with qr do  // inclui empreendimentos
    begin
      First;
      while not EOF do
        begin
          IdEmpreendimento := FieldByName('ID_EMPREENDIMENTO').AsInteger;
          nomeEmpreendimento := FieldByName('NOME').AsString;

          if (FieldByName('DATA_INICIO').AsDateTime > 0) and
             (FieldByName('DATA_CONCLUSAO2').AsDateTime > 0) then
                periodoEmpreendimento := Meses(StrToInt(FieldByName('DATA_INICIO').AsString),StrToInt(FieldByName('DATA_CONCLUSAO2').AsString))
          else
            periodoEmpreendimento := 0;

          IncluirEmpreendimento;
          Next;
        end;
    end;
  DM.freeQuery(qr);
//  IdEmpreendimento := FieldByName('ID_EMPREENDIMENTO').AsInteger;
//  nomeEmpreendimento := FieldByName('NOME').AsString;
end;

procedure TViab_Soma_Area_Admin.IncluirEmpreendimento;
var
  I : Integer;
  area : Real;
begin
  seq := seq + 1;
  periodo[seq].id := IdEmpreendimento;
  periodo[seq].nome := NomeEmpreendimento;
  SetLength(periodo[seq].meses,tamanhoPeriodo);

  for I := 0 to Length(periodo[0].meses) - 1 do
    begin
      if dti = periodo[0].meses[I].mesy  then mes_inicio := I;
    end;

  area := Area_Empreend(periodo[seq].id);
  area_total := area_total + area;
  for I := mes_inicio to mes_inicio + periodoEmpreendimento do  // inclui a area do empreend, nos meses do periodo
    begin
      periodo[seq].meses[I].area := area;
      periodo[0].meses[I].area := periodo[0].meses[I].area + area;
    end;

end;

end.
