uses
  System,
  System.Collections.Generic,
  System.Linq,
  System.Text,
  System.Threading.Tasks;
begin
  // Процент удачно преодолевших дистанцию участников. 
  // 1-я часть интервала
  var i1 : Single = 91.7;
  // Процент удачно преодолевших дистанцию участников. 
  // 2-я часть интервала.
  var i2 : Single = 91.8; 
  var r1 : Single = i1 / 100; // 1-я обыкновенная дробь
  var r2 : Single = i2 / 100; // 2-я обыкновенная дробь
  var found :Boolean = false; // Флаг наличия решения задачи
  var n : Cardinal = 0; // Число участников забега
  Console.WriteLine
  (
    'В забеге удачно преодолели дистанцию (91,7%; 91,8%) участников.'
  );
  Console.WriteLine('Каково минимальное число участников?');
  while (Not found) do
  begin
    // Находим наименьшее целое k, которое строго больше нижней границы
    var k := Math.Floor(r1 * n) + 1;
    // Проверяем, удовлетворяет ли это k верхней границе */
    if (k < r2 * n) then
    begin
      Console.WriteLine('Минимальное число участников (N):{0}', n);
      found := true;
    end
    else
    begin
      n += 1;
    end;
  end;
  Console.Read();
end.