/**
 * 
 */

let n2000= document.getElementById("n2000")//2000
let n500= document.getElementById("n500")//500
let n200= document.getElementById("n200")//200
let n100= document.getElementById("n100")//100
let n50= document.getElementById("n50")//50
let r2000= document.getElementById("r2000")//2000
let r500= document.getElementById("r500")//500
let r200= document.getElementById("r200")//200
let r100= document.getElementById("r100")//100
let r50= document.getElementById("r50")//50
let drawingPower=document.getElementById("drawingPower")
let a2000=0,a500=0,a200=0,a100=0,a50=0;
// 2000
n2000.addEventListener("keyup",function(e){
	a2000=e.target.value * 2000;
	amt_return();
	
})

n500.addEventListener("keyup",function(e){
	a500=e.target.value * 500;
	
    amt_return()
	
})

n200.addEventListener("keyup",function(e){
	a200=e.target.value * 200;
	
	amt_return()
})


n100.addEventListener("keyup",function(e){
	a100=e.target.value * 100;
	
	amt_return()
})


n50.addEventListener("keyup",function(e){
	a50=e.target.value * 50;
	amt_return()
})


let addTotal=document.getElementById("addTotal")
function amt_return(){
	let sum=0;
	sum=a2000+a500+a100+a200+a50
	addTotal.value=sum
}

let replenished=document.getElementById("replenished")
let closing_bal=document.getElementById("closing_bal")
replenished.addEventListener("keyup",function(e){
	let val=e.target.value
	replenished.value=val
	console.log(replenished.value +":"+ addTotal.value)
	if(replenished.value===addTotal.value){
		
		let dispense=document.getElementById("dispense")
		let opening_bal=document.getElementById("opening_bal")
		console.log(dispense.value +":"+ opening_bal.value)
		closing_bal.value=+replenished.value+(opening_bal.value-dispense.value)
		console.log(closing_bal.value)
	}
	else
	closing_bal.value=""
})