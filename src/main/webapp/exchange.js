/**
 * 
 */
/**
 * 
 */
// receieved amount
let t_thousand_notes= document.getElementById("2_thousand_notes")//2000
let f_hundred_notes= document.getElementById("5_hundred_notes")//500
let t_hundred_notes= document.getElementById("2_hundred_notes")//200
let o_hundred_notes= document.getElementById("1_hundred_notes")//100
let fifty_notes= document.getElementById("fifty_notes")//50
let twenty_notes= document.getElementById("twenty_notes")//20
let ten_notes= document.getElementById("ten_notes")//10
let five_notes= document.getElementById("five_notes")//5
let one_notes= document.getElementById("one_notes")//1
let c10= document.getElementById("c10")//10
let c5= document.getElementById("c5")//5
let c1= document.getElementById("c1")//1
 

// return amount
let n2000= document.getElementById("n2000")//2000
let n500= document.getElementById("n500")//500
let n200= document.getElementById("n200")//200
let n100= document.getElementById("n100")//100
let n50= document.getElementById("n50")//50
let n20= document.getElementById("n20")//20
let n10= document.getElementById("n10")//10
let n5= document.getElementById("n5")//5
let n1= document.getElementById("n1")//1
let c_10= document.getElementById("c_10")//10
let c_5= document.getElementById("c_5")//5
let c_1= document.getElementById("c_1")//1

	

// 2000
t_thousand_notes.addEventListener("keyup",function(e){
	let value=e.target.value * 2000;
	let t_thousand_val = document.getElementById("2_thousand_val");
	t_thousand_val.value=value;
	received();
	
})

f_hundred_notes.addEventListener("keyup",function(e){
	let value=e.target.value * 500;
	let f_hundred_val = document.getElementById("5_hundred_val");
    f_hundred_val.value=value;
    received()
	
})

t_hundred_notes.addEventListener("keyup",function(e){
	let value=e.target.value * 200;
	let t_hundred_val = document.getElementById("2_hundred_val");
    t_hundred_val.value=value;
	received()
})


o_hundred_notes.addEventListener("keyup",function(e){
	let value=e.target.value * 100;
	let o_hundred_val = document.getElementById("1_hundred_val");
    o_hundred_val.value=value;
	received()
})


fifty_notes.addEventListener("keyup",function(e){
	let value=e.target.value * 50;
	let val = document.getElementById("fifty_val");
    val.value=value;
	received()
})

twenty_notes.addEventListener("keyup",function(e){
	let value=e.target.value * 20;
	let val = document.getElementById("twenty_val");
    val.value=value;
	received()
})

ten_notes.addEventListener("keyup",function(e){
	let value=e.target.value * 10;
	let val = document.getElementById("ten_val");
    val.value=value;
	received()
})

five_notes.addEventListener("keyup",function(e){
	let value=e.target.value * 5;
	let val = document.getElementById("five_val");
    val.value=value;
	received()
})

one_notes.addEventListener("keyup",function(e){
	let value=e.target.value ;
	let val = document.getElementById("one_val");
    val.value=value;
	received()
})

c10.addEventListener("keyup",function(e){
	let value=e.target.value * 10;
	let val = document.getElementById("c10_val");
    val.value=value;
	received()
})

c5.addEventListener("keyup",function(e){
	let value=e.target.value * 5;
	let val = document.getElementById("c5_val");
    val.value=value;
	received()
})

c1.addEventListener("keyup",function(e){
	let value=e.target.value ;
	let val = document.getElementById("c1_val");
    val.value=value;
	received()
})

let notes=document.getElementsByClassName("notes")

function received(){
	let sum=0;
	Array.from(notes).forEach(val=>{
		if(val.value.length)
		{
		 sum+=+val.value;	
		}
		
	})
	let t=document.getElementById("received")
	t.value=sum
}


// 2000
n2000.addEventListener("keyup",function(e){
	let value=e.target.value * 2000;
	let t_thousand_val = document.getElementById("2000_val");
	t_thousand_val.value=value;
	amt_return();
	
})

n500.addEventListener("keyup",function(e){
	let value=e.target.value * 500;
	let f_hundred_val = document.getElementById("500_val");
    f_hundred_val.value=value;
    amt_return()
	
})

n200.addEventListener("keyup",function(e){
	let value=e.target.value * 200;
	let t_hundred_val = document.getElementById("200_val");
    t_hundred_val.value=value;
	amt_return()
})


n100.addEventListener("keyup",function(e){
	let value=e.target.value * 100;
	let o_hundred_val = document.getElementById("1_hundred_val");
    o_hundred_val.value=value;
	amt_return()
})


n50.addEventListener("keyup",function(e){
	let value=e.target.value * 50;
	let val = document.getElementById("50_val");
    val.value=value;
	amt_return()
})

n20.addEventListener("keyup",function(e){
	let value=e.target.value * 20;
	let val = document.getElementById("20_val");
    val.value=value;
	amt_return()
})

n10.addEventListener("keyup",function(e){
	let value=e.target.value * 10;
	let val = document.getElementById("10_val");
    val.value=value;
	amt_return()
})

n5.addEventListener("keyup",function(e){
	let value=e.target.value * 5;
	let val = document.getElementById("5_val");
    val.value=value;
	amt_return()
})

n1.addEventListener("keyup",function(e){
	let value=e.target.value ;
	let val = document.getElementById("1_val");
    val.value=value;
	amt_return()
})

c_10.addEventListener("keyup",function(e){
	let value=e.target.value * 10;
	let val = document.getElementById("c10val");
    val.value=value;
	amt_return()
})

c_5.addEventListener("keyup",function(e){
	let value=e.target.value * 5;
	let val = document.getElementById("c5val");
    val.value=value;
	amt_return()
})

c1.addEventListener("keyup",function(e){
	let value=e.target.value ;
	let val = document.getElementById("c1val");
    val.value=value;
	amt_return()
})

let note=document.getElementsByClassName("note")

function amt_return(){
	let sum=0;
	Array.from(note).forEach(val=>{
		if(val.value.length)
		{
		 sum+=+val.value;	
		}
		
	})
	let t=document.getElementById("amt_return")
	t.value=sum
}