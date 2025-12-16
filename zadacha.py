def f(x):
    return x**3 + 2*x + 16

def trapa(a, b, n):
    h = (b - a) / n
    sum_ = (f(a) + f(b)) / 2
    for i in range(1, n):
        x = a + i * h
        sum_ += f(x)
    return sum_ * h

def abs_r(x):
    return abs(x)

def calculate():
    a = float(input("Введите левую границу a: "))
    b = float(input("Введите правую границу b: "))
    n = int(input("Введите количество разбиений n: "))
    s1 = trapa(a, b, n)
    s2 = trapa(a, b, 2*n)
    err = abs_r(s2 - s1)
    print(f"Площадь методом трапеций: {s1:.8f}")
    print(f"Площадь (2n разбиений): {s2:.8f}")
    print(f"Оценка погрешности: {err:.8f}")

def show_function():
    print("f(x) = x^3 + 2*x + 16")

while True:
    print()
    print("Меню:")
    print("1 - Вычислить площадь и оценку погрешности")
    print("2 - Показать исходную функцию")
    print("3 - Выход")
    menu = input("Ваш выбор: ")

    if menu == '1':
        calculate()
    elif menu == '2':
        show_function()
    elif menu == '3':
        print("Выход.")
        break
    else:
        print("Ошибка выбора!")
