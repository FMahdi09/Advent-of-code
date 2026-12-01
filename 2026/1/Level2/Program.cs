var numbers = File.ReadLines(Path.Combine(AppContext.BaseDirectory, "input.txt"))
    .Where(line => !string.IsNullOrWhiteSpace(line))
    .Select(int.Parse)
    .ToList();

var result = numbers
    .GroupBy(n => n)
    .OrderBy(g => g.Count())
    .Select(g => g.Key)
    .Take(3)
    .Aggregate((acc, n) => acc * n);

Console.WriteLine(result);