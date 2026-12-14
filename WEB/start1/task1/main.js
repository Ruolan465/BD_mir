function checkNumber(number) { //создала функцию
    let sign;//создала переменну, хранит полож или отриц число
    if (number === 0) {//задала условия проверки четности числа
        sign = "ноль";
    } else if (number > 0) {
        sign = "положительное";
    } else {
        sign = "отрицательное";
    }
    let even_odd;//создала переменную, хранения четности числа
    if (number % 2 === 0) {//делю на 2 и проверяю остаток
        even_odd = "чётное";
    } else {
        even_odd = "нечётное";//если остаток больше 0, нечетное
    }
    console.log("Число " + number + " " + sign + " и " + even_odd);
    //вывела в косоль результат провери
}
checkNumber(49);
checkNumber(-13);
checkNumber(0);
checkNumber(13);
checkNumber(-21);