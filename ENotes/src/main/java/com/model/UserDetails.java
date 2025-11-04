package com.model;

public class UserDetails {
	private String name;
	private String m_number;
	private String email;
	private String password;
	public UserDetails() {
		}
	public String getName() {
		return name;
	}
	public void setName(String name) {
		this.name = name;
	}
	public String getM_number() {
		return m_number;
	}
	public void setM_number(String m_number) {
		this.m_number = m_number;
	}
	public String getEmail() {
		return email;
	}
	public void setEmail(String email) {
		this.email = email;
	}
	public String getPassword() {
		return password;
	}
	public void setPassword(String password) {
		this.password = password;
	}
	@Override
	public String toString() {
		return "UserDetails [name=" + name + ", m_number=" + m_number + ", email=" + email + ", password=" + password
				+ "]";
	}
	public UserDetails(String name, String m_number, String email, String password) {
		super();
		this.name = name;
		this.m_number = m_number;
		this.email = email;
		this.password = password;
	}
	
}