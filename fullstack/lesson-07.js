// const name = "Global";

// function display() {
//     const name = "Local";

//     console.log(name);
// }

// display();

// console.log(name);

// if (true) {
//     var a = 10;
//     let b = 20;
//     const c = 30;
// }

// console.log(a);
// console.log(b);
// console.log(c);

// function outer() {
//     const message = "Hello, I am jasir";

//     function inner(){
//         console.log(message);
//     }
//     inner();
// }
// outer();

// function createCounter(){
//     let count = 0;
//     return function (){
//         count += 1;
//         console.log(count);
//     }
// }
// const counter = createCounter();
// counter();
// counter();
// counter();

// function createBankAccount(initialBalence) {
//     let balence = initialBalence;

//     return {
//         deposite(amount) {
//             balence += amount;
//             return balence;
//         },
//         withdraw(amount) {
//             if (amount > balence) {
//                 return "Insufficent Balence";
//             }
//             balence -= amount;
//             return balence;
//         },
//         getBalence() {
//             return balence;
//         }
//     };
// }

// const account = createBankAccount(1000);

// console.log(account.getBalence());
// console.log(account.deposite(500));
// console.log(account.withdraw(200));

// console.log(account.getBalence());

// function add(a ,b){
//     return a + b;
// }

// function subtract(a, b){
//     return a - b;
// }

// function multiply(a, b){
//     return a * b;
// }

// function divdide(a, b){
//     return a / b;
// }

// function calculate(a, b, operation){
//     return operation(a, b);
// }


// console.log(calculate(10, 5, add));
// console.log(calculate(10, 5, subtract));
// console.log(calculate(10, 5, multiply));
// console.log(calculate(10, 5, divdide));

const numbers = [5, 10, 15, 20, 25, 30, 35, 40];

const greater = numbers.filter(number => number > 20);
const multiply = numbers.map(number => number * 2);
const calculate = numbers.reduce((a, b) => {
    return a + b;
});
const anyNumber = numbers.some(number => number > 35);
const positive = numbers.every(number => number > 0);

console.log(greater);
console.log(multiply);
console.log(calculate);
console.log(anyNumber);
console.log(positive);