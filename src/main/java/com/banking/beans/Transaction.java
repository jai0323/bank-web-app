package com.banking.beans;

import javax.persistence.Entity;
import javax.persistence.Id;
import javax.persistence.Table;

@Entity(name="transaction")
@Table(name="transaction")
public class Transaction {
     @Id
	 int tran_id;
     int n2000=0, n500=0, n200=0, n100=0, n50=0, n20=0, n10=0, n5=0, n1=0, c1=0, c5=0, c10=0;
	 String receiver,sender,dot,emp_id;
	 public String getEmp_id() {
		return emp_id;
	}
	public void setEmp_id(String emp_id) {
		this.emp_id = emp_id;
	}
	float amount;
	public int getTran_id() {
		return tran_id;
	}
	public void setTran_id(int tran_id) {
		this.tran_id = tran_id;
	}
	public String getReceiver() {
		return receiver;
	}
	public void setReceiver(String receiver) {
		this.receiver = receiver;
	}
	public String getSender() {
		return sender;
	}
	public void setSender(String sender) {
		this.sender = sender;
	}
	public String getDot() {
		return dot;
	}
	public void setDot(String dot) {
		this.dot = dot;
	}
	public float getAmount() {
		return amount;
	}
	public void setAmount(float amount) {
		this.amount = amount;
	}
	
	public int getN2000() {
		return n2000;
	}
	public void setN2000(int n2000) {
		this.n2000 = n2000;
	}
	public int getN500() {
		return n500;
	}
	public void setN500(int n500) {
		this.n500 = n500;
	}
	public int getN200() {
		return n200;
	}
	public void setN200(int n200) {
		this.n200 = n200;
	}
	public int getN100() {
		return n100;
	}
	public void setN100(int n100) {
		this.n100 = n100;
	}
	public int getN50() {
		return n50;
	}
	public void setN50(int n50) {
		this.n50 = n50;
	}
	public int getN20() {
		return n20;
	}
	public void setN20(int n20) {
		this.n20 = n20;
	}
	public int getN10() {
		return n10;
	}
	public void setN10(int n10) {
		this.n10 = n10;
	}
	public int getN5() {
		return n5;
	}
	public void setN5(int n5) {
		this.n5 = n5;
	}
	public int getN1() {
		return n1;
	}
	public void setN1(int n1) {
		this.n1 = n1;
	}
	public int getC1() {
		return c1;
	}
	public void setC1(int c1) {
		this.c1 = c1;
	}
	public int getC5() {
		return c5;
	}
	public void setC5(int c5) {
		this.c5 = c5;
	}
	public int getC10() {
		return c10;
	}
	public void setC10(int c10) {
		this.c10 = c10;
	}
	public Transaction(int tran_id, String receiver, String sender, String dot, float amount) {
	
		this.tran_id = tran_id;
		this.receiver = receiver;
		this.sender = sender;
		
		this.dot = dot;
		this.amount = amount;
	}
	
	public Transaction(String receiver, String sender, String dot, float amount) {
		
		this.receiver = receiver;
		this.sender = sender;
		
		this.dot = dot;
		this.amount = amount;
	}
	public Transaction(int n2000, int n500, int n200, int n100, int n50, int n20, int n10, int n5, int n1, int c1,
			int c5, int c10, String receiver, String sender, String dot, float amount,String emp_id) {
		
		this.n2000 = n2000;
		this.n500 = n500;
		this.n200 = n200;
		this.n100 = n100;
		this.n50 = n50;
		this.n20 = n20;
		this.n10 = n10;
		this.n5 = n5;
		this.n1 = n1;
		this.c1 = c1;
		this.c5 = c5;
		this.c10 = c10;
		this.receiver = receiver;
		this.sender = sender;
		this.dot = dot;
		this.amount = amount;
		this.emp_id=emp_id;
	}
	public Transaction(int n2000, int n500, int n200, int n100, int n50, String receiver, String sender, String dot, float amount, String emp_id) {
		this.n2000 = n2000;
		this.n500 = n500;
		this.n200 = n200;
		this.n100 = n100;
		this.n50 = n50;
		this.receiver = receiver;
		this.sender = sender;
		this.dot = dot;
		this.amount = amount;
		this.emp_id=emp_id;
	}
	public Transaction() {
		
	}
	
	 
	 
}
