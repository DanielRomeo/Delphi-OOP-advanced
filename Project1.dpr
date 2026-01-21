program Project1;

{$APPTYPE CONSOLE}

{$R *.res}

uses
  System.SysUtils,
  Employee in 'Employee.pas',
  System.Math;

var
  Emp1, Emp2 : TEmployee;

begin
  try
  Randomize;

    // Instantiate the object:
    Emp1 := TEmployee.Create('Daniel', 'Jumpman');
    Emp1.setNames;
    writeln(Emp1.getDetails);



  readln;
  except
    on E: Exception do
      Writeln(E.ClassName, ': ', E.Message);
  end;
end.
