//Сгенирировали случайное число от 1 до 10
const randomNumber = Math.floor(Math.random() * 10) + 1;
//мазрандом генер. лучайное от 0 до 1, *10 что бы были цел.чис., +1 что б без 0
let guessed = false;//создала переменную, проверяющую угадла ли польователь 
while (guessed === false) {//цикл идет, пока не угадает
    let userNumber = Number(prompt("Угадай число от 1 до 10")); //просим ввести число, и преобразуем текст в чис.зн.
    if (isNaN(userNumber)) {//проверям что бы не было букв
        console.log("Ошибка! Не воспринимаю текст!");
    } else if (userNumber === randomNumber) {//проверка совпадает ли написанное с загаданным
        console.log("В точку!");//совпали
        const image = document.getElementById("happy");
         image.style.display = "block";
        guessed = true;//завешила цикл
    } else if (userNumber < randomNumber) {//иначе
        console.log("Подумай о большем");
    } else {//иначе.2
        console.log("задумайся о меньшем");
    }
}