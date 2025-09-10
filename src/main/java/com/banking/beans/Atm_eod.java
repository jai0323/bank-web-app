package com.banking.beans;

import javax.persistence.Entity;
import javax.persistence.Id;
import javax.persistence.Table;

@Entity(name="atm_eod")
@Table(name="atm_eod")
public class Atm_eod {
     @Id
	 String acc_no;
	 float cur_bal=0,opening_bal=0;
	 String date;
	 int n2000=0, n500=0, n200=0, n100=0, n50=0;
	public String getAcc_no() {
		return acc_no;
	}
	public String getDate() {
		return date;
	}
	public void setDate(String date) {
		this.date = date;
	}
	public void setAcc_no(String acc_no) {
		this.acc_no = acc_no;
	}
	public float getCur_bal() {
		return cur_bal;
	}
	public void setCur_bal(float cur_bal) {
		this.cur_bal = cur_bal;
	}
	public float getOpening_bal() {
		return opening_bal;
	}
	public void setOpening_bal(float opening_bal) {
		this.opening_bal = opening_bal;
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
	public Atm_eod(String acc_no, float cur_bal, float opening_bal, int n2000, int n500, int n200, int n100, int n50,String date) {
		
		this.acc_no = acc_no;
		this.cur_bal = cur_bal;
		this.opening_bal = opening_bal;
		this.n2000 = n2000;
		this.n500 = n500;
		this.n200 = n200;
		this.n100 = n100;
		this.n50 = n50;
		this.date=date;
	}
	public Atm_eod() {
	
	}
	 
	 
}
