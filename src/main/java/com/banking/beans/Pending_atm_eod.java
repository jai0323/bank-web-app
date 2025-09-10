package com.banking.beans;

import javax.persistence.Entity;
import javax.persistence.Id;
import javax.persistence.Table;

@Entity(name="pending_atm_eod")
@Table(name="pending_atm_eod")
public class Pending_atm_eod {

	 @Id
	 int branchCode;
	 float dispense=0,replenished=0,opening_bal=0;
	 String date,emp_id;
	 int n2000=0, n500=0, n200=0, n100=0, n50=0, r2000=0, r500=0, r200=0, r100=0, r50=0;
	 
	


	 public Pending_atm_eod(int branchCode, float dispense, float replenished, float opening_bal, String date,
			String emp_id, int n2000, int n500, int n200, int n100, int n50, int r2000, int r500, int r200, int r100,
			int r50) {
		super();
		this.branchCode = branchCode;
		this.dispense = dispense;
		this.replenished = replenished;
		this.opening_bal = opening_bal;
		this.date = date;
		this.emp_id = emp_id;
		this.n2000 = n2000;
		this.n500 = n500;
		this.n200 = n200;
		this.n100 = n100;
		this.n50 = n50;
		this.r2000 = r2000;
		this.r500 = r500;
		this.r200 = r200;
		this.r100 = r100;
		this.r50 = r50;
	}



	public String getEmp_id() {
		return emp_id;
	}



	public void setEmp_id(String emp_id) {
		this.emp_id = emp_id;
	}



	
	public int getBranchCode() {
		return branchCode;
	}



	public void setBranchCode(int branchCode) {
		this.branchCode = branchCode;
	}



	public float getDispense() {
		return dispense;
	}



	public void setDispense(float dispense) {
		this.dispense = dispense;
	}



	public float getReplenished() {
		return replenished;
	}



	public void setReplenished(float replenished) {
		this.replenished = replenished;
	}



	public float getOpening_bal() {
		return opening_bal;
	}



	public void setOpening_bal(float opening_bal) {
		this.opening_bal = opening_bal;
	}



	public String getDate() {
		return date;
	}



	public void setDate(String date) {
		this.date = date;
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



	public int getR2000() {
		return r2000;
	}



	public void setR2000(int r2000) {
		this.r2000 = r2000;
	}



	public int getR500() {
		return r500;
	}



	public void setR500(int r500) {
		this.r500 = r500;
	}



	public int getR200() {
		return r200;
	}



	public void setR200(int r200) {
		this.r200 = r200;
	}



	public int getR100() {
		return r100;
	}



	public void setR100(int r100) {
		this.r100 = r100;
	}



	public int getR50() {
		return r50;
	}



	public void setR50(int r50) {
		this.r50 = r50;
	}



	public Pending_atm_eod() {
		// TODO Auto-generated constructor stub
	}

}
