
// function return
// function add(a, b) {
//     return a + b;
// }
// const result = add(10, 20);
// console.log(result);

// function expression

// const greet = function(){
//     console.log("hello");
// }

// greet();

/* arrow functions

// const add = (a,b)=> {
//     return a +b;
// }

// console.log(add(100, 200));

/* shorter arrow function */

// const add = (a, b) => a + b;
// console.log(add(10, 20));

// arrow function with one parameter

// const squure = number => number * number;

// console.log(squure(6));

/* arrow function with no parameter */

// const greet = () =>{
//     console.log('helo');
// }
// greet();

/* arrow function returning an object */

// const createUser = () => ({
//    name: "jasir",
//    age: 25
// });

// console.log(createUser());

/* Default parameter */

// function greet(name = "Guest"){
//     console.log(`Welcome, ${name}`);
// }
// greet('jasir');
// greet();

// const calculateTotal = (price, quantity = 1)=> {
//   return price * quantity;
// }
// console.log(calculateTotal(100, 3));
// console.log(calculateTotal(100));

/* call back function */
// function greet(name){
//     console.log(`Hello ${name}`);
// }
// function processUser(callback){
//     const userName = "jasir";
//     callback(userName);
// }

// processUser(greet);

/* call back useing arrow function */

// function calculate(a,b, callback){
//     const result = a+b;
//     callback(result);
// }

// calculate(10,20, result => {
//     console.log(`The result is ${result}`);
// })

/* higher-order function */

// function multiplier(factor){
//     return (number)=>{
//         return number * factor;
//     }
// }
// const double = multiplier(2);

// console.log(double(5));
// console.log(double(10));

/* Excercise 1: create a function called greet() that prints "Welcome to JavaScript learning!" */

function greet() {
    console.log('Welcome to JavaScript learning!');
}
greet();
greet();
greet();

/* Excercise 2: create a function called calculateArea(length, width) */

function calculateArea(length, width) {
    return length * width;
}
console.log(calculateArea(10, 20));

/* Excercise 3: create a function called checkEvenOdd(number) */

function checkEvenOdd(number) {
    if (number % 2 == 0) {
        return "Even Number!";
    } else {
        return "Odd Number!";
    }
}
console.log(checkEvenOdd(10));
console.log(checkEvenOdd(7));
console.log(checkEvenOdd(25));

/* Excercise 4: crate a arrow function called findMaximum(a, b) that return the larger number */

const findMaximum = (a, b) => {
    if (a > b) {
        return `larger number is ${a}`;
    } else {
        return `larger number is ${b}`;
    }
}
console.log(findMaximum(100, 20));

/* Excercise 5: create two function:
                - greetUser(name) - prints a welcome message
                - processUser(callback)- calls the callback with "jasir" */

function greetUser(name) {
    console.log(`welcom, ${name}`);
}
function processUser(callback) {
    const userNmae = "Jasir";
    callback(userNmae);
}
processUser(greetUser);

// Excercise 6: without running code explanin the output */

function calculate(a, b) {
    console.log(a + b);
}
const result = calculate(10, 20);
console.log(result);
/* output: 
 30
 undefined 
 reason:  because it doesn't return anything
 */

function calculateTotalPrice(price, quantity) {
    return price * quantity;
}
function applyDiscount(total, discountPercentage) {
    return total - (total * discountPercentage) / 100; 
}

const finalPrice = applyDiscount(calculateTotalPrice(500, 2), 10);

console.log(finalPrice);