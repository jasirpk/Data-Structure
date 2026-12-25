const myPromise = new Promise((resolve, reject) => {
    resolve("Mission accomplished");
});

myPromise.then((result) => {
    console.log(result);
});

const rejectPromise = new Promise((resolve, reject) => {
    reject("Something went wrong");
});

rejectPromise.catch((error) => {
    console.log(error);
});