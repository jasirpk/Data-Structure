/* Access the last element */
// const languages = ["Dart", "JavaScript", "Python"];

// console.log(languages[languages.length - 1]);

// console.log(languages.at(-1));

/* Adding elements to an array */

// push() 

// const skills = ['Flutter', 'dart'];

// skills.push("Java Script");
// console.log(skills);

// skills.push("TypeScript", "Node.js");
// console.log(skills);

/* Add element to beginning */

// const skills = ["Dart", "JavaScript"];

// skills.unshift("Flutter");
// console.log(skills);

// const skills = ["Flutter", "Dart", "JavaScript"];
// console.log(skills);

// // const removed = skills.pop();
// const removed = skills.shift();
// console.log(skills);
// console.log(removed);

/* Updating array elements */

// const skills = ["Flutter", "Dart", "JavaScript"];

// skills[2] = "TypeScript";
// console.log(skills);

// const skills = ["Flutter", "Dart", "JavaScript"];

// skills.forEach(function (skill) {
//     console.log(skill);
// }); // Normal Function

// skills.forEach(skill => {
//     console.log(skill);
// }); // arrow function

/* Accessing index and value */

// const skills = ["Flutter", "Dart", "JavaScript"];

// skills.forEach((skill, index)=>{
//     console.log(`${index}: ${skill}`);
// });

/* map() - Transforming arrays */

// const numbers = [1, 2, 3, 4, 5];

// const doubled = numbers.map(number => {
//     return number * 2;
// });
// console.log(doubled);

// const names = ["jasir", "rahul", 'anu'];
// const upperCaseNames = names.map(name => {
//     return name[0].toUpperCase() + name.substring(1);
// });
// console.log(upperCaseNames);

// const products = [
//     {id: 1, name: "Laptop", price: 50000},
//     {id: 2, name: "mobile", price: 20000},
//     {id: 3, name: "tablet", price: 15000},
// ];

// const productNames = products.map(product=> product.name);

// console.log(productNames);

/* Filtering arrays */

// const numbers = [10, 15, 20, 25, 30, 35];

// const evenNumbers = numbers.filter(number => number % 2 == 0);
// console.log(evenNumbers);

// const products = [
//     {name: "Laptop", price: 50000},
//     {name: "Mobile", price: 20000},
//     {name: "Tablet", price: 15000},
//     {name: "Monitor", price: 12000},
// ];

// const affordableProducts = products.filter(product => product.price < 20000);
// console.log(affordableProducts);

/* find() - Finding an element */

// const numbers = [10, 15, 20, 25, 30, 35];

// const result = numbers.find(number => number > 25);
// console.log(result);

// const users = [
//     { id: 1, name: "jasir" },
//     { id: 2, name: "Rahul" },
//     { id: 3, name: "Anu" },
// ];

// const user = users.find(user => user.id === 2);

// console.log(user);

// const numbers = [10, 15, 20, 25, 30, 35];

// const index = numbers.findIndex(number => number === 30);
// console.log(index);

/* recuce() - Reducing an array to one value */

// const numbers = [10, 15, 20, 25, 30, 35];

// const total = numbers.reduce((a,b)=>{
//     return a + b;
// }, 0);
// console.log(total);

// const cart = [
//     {name: "Laptop", price: 50000, quantity: 1},
//     {name: "Mouse", price: 1000, quantity: 2},
//     {name: "Keyboard", price: 2000, quantity: 1}
// ];

// const total = cart.reduceRight((a,b)=>{
//     return a + b.price * b.quantity;
// }, 0);
// console.log(total);

/* some() - Does at least one element match? */

// const scores = [35, 45, 75, 90];

// const hasPassed = scores.some(score => score >= 50);
// console.log(hasPassed);

/* every() - Do all elements match? */

// const scores = [65, 55, 75, 90];

// const allPassed = scores.every(score => score >= 50);
// console.log(allPassed);

/* sort() */

// const names = ["Rahul", "Anu", "Jasir"];
// names.sort();
// console.log(names);

// const numbers = [100, 5, 25, 10];
// numbers.sort();
// console.log(numbers);
// numbers.sort((a, b)=> a - b);
// console.log(`Ascending order: ${numbers}`);
// numbers.sort((a,b)=> b - a);
// console.log(`for descending numberical ordrer: ${numbers}`);

/* reverse an array */

// const numbers = [1,2,3,4,5];

// // numbers.reverse();
// const reversed = numbers.toReversed();

// console.log(reversed);

/* slice() -  extract the portion */

// const numbers = [10, 20, 30, 40, 50];

// const result = numbers.slice(1, 4);

// console.log(result);
// console.log(numbers);

/* splice() - modify the original array by removing, replacing,  or inserting elements */

/* removing */

// const numbers = [10, 20, 30, 40, 50];

// numbers.splice(1, 2);
// console.log(numbers);

/* method chaining */

const products = [
    { name: "Laptop", price: 50000 },
    { name: "Mobile", price: 20000 },
    { name: "Tablet", price: 15000 },
    { name: "Monitor", price: 12000 }]

    const result = products.filter(product => product.price >= 15000).map(product => product.name);

    console.log(result);