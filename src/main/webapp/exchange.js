// --- RECEIVED SECTION ---
const receivedNotes = [2000, 500, 200, 100, 50, 20, 10, 5, 1];
const receivedCoins = [10, 5, 1];

function updateReceivedTotal() {
    let total = 0;

    receivedNotes.forEach(n => {
        const input = document.getElementById(`${n}_notes`);
        const valEl = document.getElementById(`${n}_val`);
        const value = parseInt(input.value) || 0;
        valEl.textContent = value * n;
        total += value * n;
    });

    receivedCoins.forEach(c => {
        const input = document.getElementById(`c${c}`);
        const valEl = document.getElementById(`c${c}_val`);
        const value = parseInt(input.value) || 0;
        valEl.textContent = value * c;
        total += value * c;
    });

    document.getElementById('received').value = total;
}

// Add event listeners for all received inputs
[...receivedNotes.map(n => document.getElementById(`${n}_notes`)),
 ...receivedCoins.map(c => document.getElementById(`c${c}`))].forEach(input => {
    input.addEventListener('input', updateReceivedTotal);
});


// --- RETURN SECTION ---
const returnNotes = receivedNotes;
const returnCoins = receivedCoins;

function updateReturnTotal() {
    let total = 0;

    returnNotes.forEach(n => {
        const input = document.getElementById(`n${n}`);
        const valEl = document.getElementById(`${n}_val`);
        const value = parseInt(input.value) || 0;
        valEl.textContent = value * n;
        total += value * n;
    });

    returnCoins.forEach(c => {
        const input = document.getElementById(`c_${c}`);
        const valEl = document.getElementById(`c${c}val`);
        const value = parseInt(input.value) || 0;
        valEl.textContent = value * c;
        total += value * c;
    });

    document.getElementById('amt_return').value = total;
}

// Add event listeners for all return inputs
[...returnNotes.map(n => document.getElementById(`n${n}`)),
 ...returnCoins.map(c => document.getElementById(`c_${c}`))].forEach(input => {
    input.addEventListener('input', updateReturnTotal);
});

// Initialize totals on page load
updateReceivedTotal();
updateReturnTotal();
