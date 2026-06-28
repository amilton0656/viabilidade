unit Viab_Custo_Adm_MostrarU;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, GCC_Padrao_Cons01, Grids, DBGrids, DB;

type
  TViab_Custo_Adm_Mostrar = class(TGCC_Padrao_Consulta01)
    DS: TDataSource;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Viab_Custo_Adm_Mostrar: TViab_Custo_Adm_Mostrar;

implementation

uses Viab_EstudoU;

{$R *.dfm}

end.
