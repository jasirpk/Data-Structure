// const myPromise = new Promise((resolve, reject) => {
//     resolve("Mission accomplished");
// });
// myPromise.then((result) => {
//     console.log(result);
// });

// const rejectPromise = new Promise((resolve, reject) => {
//     reject("Something went wrong");
// });

// rejectPromise.catch((error) => {
//     console.log(error);
// });

// const promise = new Promise((resolve, reject)=> {
//     resolve("JavaScript learning completed");
// });
// promise.then((result) => {
//     console.log(result);
// });

// const rejection = new Promise((resolve, reject)=> {
//     reject("Something went wrong");
// });

// rejection.catch((error) => {
//     console.log(error);
// });

// const promise = new Promise((resolve) => {
//     resolve(10);
// });

// promise.then((multiply) => {
//     return multiply * 2;
// }).then((add) => {
//     return add + 5;
// }).then((multiply) => {
//     return multiply * 3;
// }).then((result) => {
//     console.log(result);
// });

// function getUser() {
//     return new Promise((resolve) => {
//         resolve({
//             id: 1,
//             name: "Jasir",
//             role: "Developer"
//         });
//     });
// }
// async function displayUser() {
//     const user = await getUser();
//     console.log(`${user.name}: ${user.role}`);
// }

// displayUser();

// const promise = new Promise((resolve, reject) => {
//     reject("Error: Database connection failed");
// });

// async function getRejection() {
//     try {
//         await promise;
//     } catch (error) {
//         console.log(`Error failed: ${error}`);
//     }
// }

// getRejection();

// async function getUsers() {
//     try {
//         const response = await fetch("https://jsonplaceholder.typicode.com/users");

//         if (!response.ok) {
//             throw new Error(`Http error ${response.status}`);
//         }
//         const users = await response.json();
//         console.log(users);
//     } catch (error) {
//         console.error("Failed to fetch users:", error.message);
//     }
// }
// getUsers();

// promise.all()
// const p1 = Promise.resolve("User");
// const p2 = Promise.resolve("Tasks");
// const p3 = Promise.resolve("Projects");

// Promise.all([p1,p2, p3]).then((results)=> {
//     console.log(results);
// });

// promise.any()

// const p1 = Promise.reject("Failed");
// const p2 = Promise.resolve("Success");
// const p3 = Promise.resolve("Another Success");

// Promise.any([p1, p2, p3]).then(console.log);

function getUser() {
    return new Promise((resolve) => {
        setTimeout(() => {
            resolve({
                id: 1,
                name: "Jasir"
            });
        }, 1000);
    });
}

function getTasks() {
    return new Promise((resolve) => {
        setTimeout(() => {
            resolve([
                { id: 1, title: "Learn JavaScript", status: "completed" },
                { id: 2, title: "Learn TypeScript", status: "pending" },
                { id: 3, title: "Build TaskFlow", status: "pending" }
            ]);
        }, 1500);
    });
}

async function loadDashboard() {
    try {
        console.log("Loading dashboard...");
        const [user, task] = await Promise.all([getUser(), getTasks()]);

        console.log("User:", user);
        console.log("Tasks", task);
    } catch (error) {
        console.error("Dashboard loading failed:", error);
    } finally {
        console.log("Dashboard request finished..");
    }
}
loadDashboard();