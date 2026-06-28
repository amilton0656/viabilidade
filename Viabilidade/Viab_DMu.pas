unit Viab_DMu;

interface

uses
  SysUtils, Classes, RpDefine, RpRave, RpRender, RpRenderPDF, RpBase, RpSystem;

type
  TViab_DM = class(TDataModule)
    Resumo: TRvProject;
    Custo: TRvProject;
    Custos_All: TRvProject;
    Fluxo: TRvProject;
    Param: TRvProject;
    Tabela: TRvProject;
    Vendas: TRvProject;
    RvSysystem: TRvSystem;
    RvRenderPDF: TRvRenderPDF;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Viab_DM: TViab_DM;

implementation


{$R *.dfm}

end.
