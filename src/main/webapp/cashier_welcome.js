// cashier_welcome.js

// Get all note and coin input fields
const notesInputs = document.querySelectorAll(".notes-input");

// Add event listener to each input to calculate value
notesInputs.forEach(input => {
    input.addEventListener("keyup", e => {
        const multiplier = +input.dataset.multiplier; // note/coin value
        const valueField = document.getElementById(input.dataset.valueField); // output field
        valueField.value = multiplier * (+input.value || 0); // calculate total for that note/coin
        updateTotal();
    });

    input.addEventListener("change", e => {
        const multiplier = +input.dataset.multiplier;
        const valueField = document.getElementById(input.dataset.valueField);
        valueField.value = multiplier * (+input.value || 0);
        updateTotal();
    });
});

// Function to update the total amount
function updateTotal() {
    let total = 0;
    document.querySelectorAll(".notes-value").forEach(val => {
        total += +val.value || 0;
    });
    document.getElementById("total").value = total;
}

//
