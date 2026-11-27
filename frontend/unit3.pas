unit Unit3;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, StdCtrls, Unit2;

type

  { TForm2 }

  TForm2 = class(TForm)
    btnCliente: TButton;
    Label1: TLabel;
    procedure btnClienteClick(Sender: TObject);
  private

  public

  end;

var
  Form2: TForm2;

implementation

{$R *.lfm}

{ TForm2 }

procedure TForm2.btnClienteClick(Sender: TObject);
begin
  Form11.Show;

end;

end.

