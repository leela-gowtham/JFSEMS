package com.DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.model.UserDetails;

public class UserDAO {
	Connection connection = null;
	public boolean addUser(UserDetails obj) throws ClassNotFoundException, SQLException {
		connection = ConnectionManager.getConnection();
		String query = "insert into user(name,mobile,email,password) values(?,?,?,?)";
		PreparedStatement statement = connection.prepareStatement(query);
		statement.setString(1,obj.getName());
		statement.setString(2,obj.getM_number());
		statement.setString(3,obj.getEmail());
		statement.setString(4, obj.getPassword());
		
		int count = statement.executeUpdate();
		if(count == 1) {
			return true;
		}
		else {
			return false;
		}
	}
	public void commit() throws SQLException {
		connection.commit();
		connection.close();	
	}
	public void rollback() throws SQLException {
		connection.rollback();
		connection.close();
	}
	public boolean checkLogin(String email, String password) throws ClassNotFoundException, SQLException {
		Connection connection = ConnectionManager.getConnection();
		connection.setAutoCommit(true);
		String query = "select count(*) from user where email = ? and password = ?";
		PreparedStatement statement = connection.prepareStatement(query);
		statement.setString(1, email);
		statement.setString(2, password);
		ResultSet set = statement.executeQuery();
		int count = 0;
		if(set.next()) {
			count = set.getInt(1);
		}
		connection.close();
		if(count == 1) {
			return true;
		}else {
			return false;
		}
	}
		
}
