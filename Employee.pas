unit Employee;

interface

uses
System.Math,
System.SysUtils;

type TEmployee = class
  private
    fFirstname: string;
    fLastname: string;
    fStaffnumber: integer;
  public
    constructor Create(firstname: string;  lastname: string);
    //accessors:
    function getDetails: string;
    function generateStaffNumber: integer;

    // mutators:
    procedure setNames;

end;

implementation

// implementing the create:
constructor TEmployee.Create(firstname: string; lastname: string);
begin
  fFirstname:= firstname;
  fLastname:= lastname;
  fStaffnumber := generateStaffNumber;
end;

// implement the generateStaffNumber:
function TEmployee.generateStaffNumber: Integer;
var
  randomValue: integer;
begin
  randomValue := RandomRange(1000,9999);
  Result := randomValue;
end;

// implement the getDetails:
function TEmployee.getDetails: string;
var
sOutput : string;
begin
   sOutput := 'Firstname :' + fFirstname + ', Lastname: '+ fLastname
   + ', Staffnumber: ' + inttostr(fStaffnumber);
   Result:= sOutput;
end;

// implement the setNames:
procedure TEmployee.setNames;
var
sFirstname, sLastname: string;
begin
  Writeln('Enter the employees firstname :'+sLineBreak);
  Readln(sFirstname);
  Writeln('Enter the employees lastname :'+sLineBreak);
  Readln(sLastname);

  // set the values:
  fFirstname := sFirstname;
  fLastname := sLastname;

end;



end.
