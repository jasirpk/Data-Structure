
// let number = 10;
// number = 20;
// console.log(number);

// const developer = "Jasir";
// developer = "PK";
// console.log(developer);

// if(number == 20){
//     let name = "jasir";
//     var age = 25;
//     const city = "Malappuram";
// }
// console.log(name);
// console.log(age);
// console.log(city);

// 1. Declare five variables and print their values and types. 
const firstName = "jasir";
const age = 25;
const isDeveloper = true;
const city = null;
let country;
console.log(firstName);
console.log(typeof firstName);
console.log(age);
console.log(typeof age);
console.log(isDeveloper);
console.log(typeof isDeveloper);
console.log(city);
console.log(typeof city);
console.log(country);
console.log(typeof country);


// 2. create developer object wiht name, age and skillls. and print each property
const developer = {
    name: 'Ranju',
    age: 30,
    skills : ['flutter', 'dart', 'javascrip', 'typeScript']
}
console.log(developer.name);
console.log(developer.age);
console.log(developer.skills);


// 3.five programming languages. and first and last elements
const languages = ['Dart', "JavaScript", "TypeScript", "Python", "c"];
console.log(languages[0]);
console.log(languages[4]);

// convert "250" into number and "javaScript" into boolean.

const number = "250";
const convertedNumber = Number(number);

const language = "JavaScript";
const convertedLanguage = Boolean(language);

console.log(convertedNumber);
console.log(typeof convertedNumber);

console.log(convertedLanguage);
console.log(typeof convertedLanguage);

// 5. predict outputs

console.log(10 + "20"); // 1020 - convert 10 to a string and joins the values
console.log(10 - "5"); // 5 - convrt 5 into a number after subtraction
console.log(typeof []); // object 
console.log(typeof NaN); // number
console.log(Boolean("")); // false
console.log(Boolean("false")); // true