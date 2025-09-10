/**
 * 
 */
/**
 * 
 */
let form = document.getElementById("form")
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
 


	

// 2000
t_thousand_notes.addEventListener("keyup",function(e){
	let value=e.target.value * 2000;
	let t_thousand_val = document.getElementById("2_thousand_val");
	t_thousand_val.value=value;
	total();
	
})

f_hundred_notes.addEventListener("keyup",function(e){
	let value=e.target.value * 500;
	let f_hundred_val = document.getElementById("5_hundred_val");
    f_hundred_val.value=value;
    total()
	
})

t_hundred_notes.addEventListener("keyup",function(e){
	let value=e.target.value * 200;
	let t_hundred_val = document.getElementById("2_hundred_val");
    t_hundred_val.value=value;
	total()
})


o_hundred_notes.addEventListener("keyup",function(e){
	let value=e.target.value * 100;
	let o_hundred_val = document.getElementById("1_hundred_val");
    o_hundred_val.value=value;
	total()
})


fifty_notes.addEventListener("keyup",function(e){
	let value=e.target.value * 50;
	let val = document.getElementById("fifty_val");
    val.value=value;
	total()
})

twenty_notes.addEventListener("keyup",function(e){
	let value=e.target.value * 20;
	let val = document.getElementById("twenty_val");
    val.value=value;
	total()
})

ten_notes.addEventListener("keyup",function(e){
	let value=e.target.value * 10;
	let val = document.getElementById("ten_val");
    val.value=value;
	total()
})

five_notes.addEventListener("keyup",function(e){
	let value=e.target.value * 5;
	let val = document.getElementById("five_val");
    val.value=value;
	total()
})

one_notes.addEventListener("keyup",function(e){
	let value=e.target.value ;
	let val = document.getElementById("one_val");
    val.value=value;
	total()
})

c10.addEventListener("keyup",function(e){
	let value=e.target.value * 10;
	let val = document.getElementById("c10_val");
    val.value=value;
	total()
})

c5.addEventListener("keyup",function(e){
	let value=e.target.value * 5;
	let val = document.getElementById("c5_val");
    val.value=value;
	total()
})

c1.addEventListener("keyup",function(e){
	let value=e.target.value ;
	let val = document.getElementById("c1_val");
    val.value=value;
	total()
})

let notes=document.getElementsByClassName("notes")

function total(){
	let sum=0;
	Array.from(notes).forEach(val=>{
		if(val.value.length)
		{
		 sum+=+val.value;	
		}
		
	})
	let t=document.getElementById("total")
	t.value=sum
}