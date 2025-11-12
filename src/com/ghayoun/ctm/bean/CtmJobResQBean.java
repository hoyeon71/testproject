package com.ghayoun.ctm.bean;

import java.io.Serializable;

public class CtmJobResQBean implements Serializable {
	
	private String key  		= "";
	
	private String res_name   		= "";
	private String quant   		= "";
	
	public String getRes_name() {
		return res_name;
	}
	public void setRes_name(String res_name) {
		this.res_name = res_name;
	}
	public String getQuant() {
		return quant;
	}
	public void setQuant(String quant) {
		this.quant = quant;
	}
	public String getKey() {
		return key;
	}
	public void setKey(String key) {
		this.key = key;
	}
	
}
