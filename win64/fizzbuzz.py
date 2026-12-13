results = []

for number in range(1, 101):
    if number % 15 == 0:
        results.append("fizzbuzz")
    elif number % 3 == 0:
        results.append("fizz")
    elif number % 5 == 0:
        results.append("buzz")
    else:
        results.append(str(number))

print(", ".join(results) + ".")