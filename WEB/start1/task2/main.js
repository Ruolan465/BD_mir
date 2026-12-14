//через цикл
const numbers = [4, 8, 15, 16, 23, 42];//создала массив чисел
const big_numbers = [];//создала пустой мас. для соханения чис. >10
let sum = 0;//создала переменную для хранения суммы(н.з. 0)
let max_number = numbers[0];//первый элм.масс. как макс. число
for (let i = 0; i < numbers.length; i++) {//перебор всех элементов
    sum += numbers[i];//прибавила текущ. число к общ.сум.
    if (numbers[i] > max_number) {//больше ли тек.чис. чем макс.
        max_number = numbers[i];//если больше, записываем новое
    }
    if (numbers[i] > 10) {//проверка, больше ли 10 тек.чис.
        big_numbers.push(numbers[i]);//если да, добав в ноов. массив
    }
}
console.log("Sum:", sum);//вывла результаты в консоль
console.log("Max number:", max_number);
console.log("Big numbers:", big_numbers);

//метод массивов
//нашла сумму всех элем.масс.
const sumMethod = numbers.reduce((acc, curr) => acc + curr, 0);
//редук перебиррает элем.масс. и суммирует их
//акк хранит тек.сум., курр хранит тек.элем. 0 нач.зн.

//нашла макс.сумм
const maxMethod = Math.max(...numbers);
//маз.макс находит макс.чис. в масс, 
//намберс оператор разворачивает масс в аргументы

//СОздала масс. для чис>10
const bigNumbersMethod = numbers.filter(num => num > 10);
//фильтр фитрует пo параметру >10

console.log("Sum (mass method):", sumMethod);
console.log("Max number (massmethod):", maxMethod);
console.log("Big numbers (mass method):", bigNumbersMethod);
//вывела в консоль