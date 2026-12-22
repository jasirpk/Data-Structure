
// const student = {
//     name: "jasir",
//     age: 25,
//     course: "Master Of Computer Application",
//     email: "jasir@example.com"
// };
// console.log(student);
// console.log(student.name);
// console.log(student.age);
// console.log(student.course);
// console.log(student.email);

// console.log("\nAfter update course: ");
// student.course = "MCA";
// console.log(student.course);

// console.log("\n After add a new property:");
// student.city = "Banglore";
// console.log(student.city);

// console.log("AFter delete email property: ");
// delete student.email;
// console.log(student);

// const product = {
//     name: "Macbook Air",
//     price: 100000,
//     quantity: 2,
//     calculateTotal() {

//         return this.price * this.quantity;
//     }
// };
// const restult = product.calculateTotal();
// console.log(restult);

// Nested Objects

// const employee = {
//     name: "jasir",
//     age: 25,
//     department: {
//         name: "Engineering",
//         location: "Kerala"
//     },
//     skills: ["Flutter", "JavaScript", "Node.js"],
// };

// console.log(employee.name);
// console.log(employee.department.name);
// console.log(employee.department.location);
// console.log(employee.skills[0]);

// Object Methods

// const developer = {
//     name: "Jasir",
//     age: 25,
//     skills: ["Flutter", "JavaScript", "Node.js"]
// };
// console.log(Object.keys(developer));
// console.log(Object.values(developer));
// console.log(Object.entries(developer));

// Destructuring

// const user = {
//     name: "Jasir",
//     age: 25,
//     email: "jasir@example.com",
//     role: "Flutter Developer"
// };

// const { name, age, role: jobTitle, country = "india" } = user;

// console.log(name);
// console.log(jobTitle);
// console.log(country);

// Exercise 6 – Spread and Rest
// const user = {
//     name: "Jasir",
//     age: 25,
//     role: "Flutter Developer",
//     location: "Kerala"
// };

// const newUser = {
//     ...user,
//     role: "Full Stack Developer",
//     skills: ["Flutter", "Dart", "JavaScript"],

// };
// console.log(newUser);

// const {name, ...otherDetails} = user;

// console.log(name);
// console.log(otherDetails);

// Exercise 7 – Optional Chaining

// const response = {
//     success: true,
//     data: {
//         user: {
//             name: "Jasir",
//             address: {
//                 city: "Kozhikode"
//             }
//         }
//     }
// };

// console.log(response.data.user?.name);
// console.log(response.data.user?.address?.city);
// console.log(response.data.user?.phoneNumber);
// console.log(response.data.user.address?.contry);

// Exercise 8 – Real-World Challenge

const task = {
    id: 1,
    title: "Learn JavaScript",
    status: "in-progress",
    priority: "high",
    assignedTo: {
        name: "Jasir",
        role: "Developer"
    }
};
console.log(task.title);
console.log(task.assignedTo.name);

const {title , status} = task;

console.log(title);
console.log(status);

const updatedTask = {
    ...task,
    status: "Completed",
    completedAt: "12/12/2026"
};

console.log(updatedTask);
console.log(updatedTask?.startedAt);