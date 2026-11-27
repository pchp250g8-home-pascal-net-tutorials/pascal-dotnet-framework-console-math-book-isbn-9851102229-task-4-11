uses 
  System,
  System.Collections.Generic,
  System.Linq,
  System.Text,
  System.Threading.Tasks;
begin
   // Percentage of participants who successfully completed the distance. 
   // The 1st part of the interval
   var i1 : Single = 91.7;
   // Percentage of participants who successfully completed the distance. 
   // The 2nd part of the interval
   var i2 : Single = 91.8; 
   var r1 : Single = i1 / 100; // The 1st rational fraction
   var r2 : Single = i2 / 100; // The 2nd rational fraction
   var found : Boolean = false; // Flag wich sgnals that solution is found
   var n : Cardinal = 0; // Number of participants of the race
   Console.WriteLine
   (
     'Between 91.7% and 91.8% of participants successfully completed the race.'
   );
   Console.WriteLine('What is the minimum number of participants?');
   while (Not found) do
   begin
    // Find the smallest integer k that is strictly greater 
    // than the lower bound
    var k := Math.Floor(r1 * n) + 1;
    // Check if this k satisfies the upper bound
    if (k < r2 * n) then
    begin
      Console.WriteLine('Minimum number of participants (N):{0}', n);
      found := true;
    end
    else
    begin
      n += 1;
    end;
  end;
  Console.Read();
end.