const students = [//создала массив с инф. об учниках и их оценках
    { name: "Anna", grade: 4 },
    { name: "Dmitry", grade: 3 },
    { name: "Olga", grade: 5 },
    { name: "Nikita", grade: 2 },
    { name: "Maria", grade: 4 },
    { name: "Artem", grade: 3 },
    { name: "Elena", grade: 5 },
    { name: "Ilya", grade: 4 },
    { name: "Sofia", grade: 2 },
    { name: "Maxim", grade: 5 } 
];
function filterAndAverage(students, minGrade) {//создала функцию поиска учеников, поиск ср.зн
    const topStudents = students.filter(student => student.grade > minGrade);
//отобрала с оценкой выше аданнойв новый массив
    console.log("Ученики с оценкой выше " + minGrade + ":");//вывела в консоль
    for (let i = 0; i < topStudents.length; i++) {//перебрала мас., вывела имя и оценку
 console.log(topStudents[i].name + " - " + topStudents[i].grade);
}
    const sum = students.reduce((acc, student) => acc + student.grade, 0);
//сложила все оценки через редьюс
    const average = sum / students.length;//поделила сум. оценок на аколва учеников
    console.log("Средняя оценка класса: " + average.toFixed(2));
}//вывела ср.знач, округлила до 2 знаков
filterAndAverage(students, 2);//задала мин. оценку