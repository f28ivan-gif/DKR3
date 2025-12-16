var
  a, b: real;
  n, menu: integer;

function f(x: real): real;
begin
  f := x*x*x + 2*x + 16;
end;

function trapa(a, b: real; n: integer): real;
var
  h, x, sum: real;
  i: integer;
begin
  h := (b - a) / n;
  sum := (f(a) + f(b)) / 2;
  for i := 1 to n - 1 do
  begin
    x := a + i * h;
    sum := sum + f(x);
  end;
  trapa := sum * h;
end;

function AbsR(x: real): real;
begin
  if x < 0 then AbsR := -x
  else AbsR := x;
end;

procedure Calculate;
var
  s1, s2, err: real;
begin
  write('Введите левую границу a: ');
  readln(a);
  write('Введите правую границу b: ');
  readln(b);
  write('Введите количество разбиений n: ');
  readln(n);
  s1 := trapa(a, b, n);
  s2 := trapa(a, b, 2*n);
  err := AbsR(s2 - s1);
  writeln('Площадь методом трапеций: ', s1:0:8);
  writeln('Площадь (2n разбиений): ', s2:0:8);
  writeln('Оценка погрешности: ', err:0:8);
end;

procedure ShowFunction;
begin
  writeln('f(x) = x^3 + 2*x + 16');
end;

begin
  repeat
    writeln;
    writeln('Меню:');
    writeln('1 - Вычислить площадь и оценку погрешности');
    writeln('2 - Показать исходную функцию');
    writeln('3 - Выход');
    write('Ваш выбор: ');
    readln(menu);

    case menu of
      1: Calculate;
      2: ShowFunction;
      3: writeln('Выход.');
    else
      writeln('Ошибка выбора!');
    end;

  until menu = 3;
end.