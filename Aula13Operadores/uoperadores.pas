unit uOperadores;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, StdCtrls, LCLType;

type

  { TForm1 }

  TForm1 = class(TForm)
    btnAdd: TButton;
    btnSub: TButton;
    btnDiv: TButton;
    btnMul: TButton;
    Edit1: TEdit;
    Edit2: TEdit;
    Result: TStaticText;
    procedure btnAddClick(Sender: TObject);
    procedure btnDivClick(Sender: TObject);
    procedure btnMulClick(Sender: TObject);
    procedure btnSubClick(Sender: TObject);
    procedure Edit1KeyPress(Sender: TObject; var Key: char);
  private

  public

  end;

var
  Form1: TForm1;

implementation

{$R *.lfm}

{ TForm1 }

procedure TForm1.btnAddClick(Sender: TObject);
var x : Integer;
var y : Integer;
var r : Integer;
begin
  x := StrToInt(Edit1.Text);
  y := StrToInt(Edit2.Text);
  r := x + y;
  Result.Caption := r.toString();
end;

procedure TForm1.btnDivClick(Sender: TObject);
var x : Integer;
var y : Integer;
var r : Integer;
begin
  x := StrToInt(Edit1.Text);
  y := StrToInt(Edit2.Text);
  if y = 0 then begin r := 0; end else r := x div y;
  Result.Caption := r.toString();
end;

procedure TForm1.btnMulClick(Sender: TObject);
var x : Integer;
var y : Integer;
var r : Integer;
begin
  x := StrToInt(Edit1.Text);
  y := StrToInt(Edit2.Text);
  r := x * y;
  Result.Caption := r.toString();
end;

procedure TForm1.btnSubClick(Sender: TObject);
var x : Integer;
var y : Integer;
var r : Integer;
begin
 x := StrToInt(Edit1.Text);
 y := StrToInt(Edit2.Text);
 r := x - y;
 if r < 0 then r := 0;
 Result.Caption := r.toString();
end;

procedure TForm1.Edit1KeyPress(Sender: TObject; var Key: char);
begin
 if not (Key in ['0'..'9', Char(VK_BACK), Char(VK_DELETE)]) then Key := #0;
end;

end.

