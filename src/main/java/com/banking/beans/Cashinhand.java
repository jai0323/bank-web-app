package com.banking.beans;

import javax.persistence.Entity;
import javax.persistence.Id;
import javax.persistence.Table;

@Entity(name="cashinhand")
@Table(name="cashinhand")
public class Cashinhand {
    @Id
    int branchCode;
	float balance;
	int status;
	 int n2000, n500, n200, n100, n50, n20, n10, n5, n1, c1, c5, c10;
	public int getStatus() {
		return status;
	}
	public void setStatus(int status) {
		this.status = status;
	}
	public float getBalance() {
		return balance;
	}
	public void setBalance(float balance) {
		this.balance = balance;
	}
	public int getBranchCode() {
		return branchCode;
	}
	
	public void setBranchCode(int branchCode) {
		this.branchCode = branchCode;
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
	
	
	public Cashinhand(int branchCode, float balance, int n2000, int n500, int n200, int n100, int n50, int n20, int n10,
			int n5, int n1, int c1, int c5, int c10) {
		super();
		this.branchCode = branchCode;
		this.balance = balance;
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
	}
	public Cashinhand(int branchCode, float balance, int status) {
		super();
		this.branchCode = branchCode;
		this.balance = balance;
		this.status = status;
	}
	public Cashinhand(int branchCode, int status) {
		super();
		this.branchCode = branchCode;
		this.status = status;
	}
	public Cashinhand() {
		
	}
	public Cashinhand(int branchCode, float balance, int status, int n2000, int n500, int n200, int n100, int n50,
			int n20, int n10, int n5, int n1, int c1, int c5, int c10) {
		super();
		this.branchCode = branchCode;
		this.balance = balance;
		this.status = status;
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
	}
	
	
}
