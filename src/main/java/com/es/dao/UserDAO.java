package com.es.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

import com.es.dto.User;
import com.es.util.DbConnection;

public class UserDAO {
	Connection con = DbConnection.getconnection();

	public boolean registerUser(User u) {
		String sql = "insert into user(name,email,phone,password) values(?,?,?,?)";

		try {
			PreparedStatement pstmt = con.prepareStatement(sql);
			pstmt.setString(1, u.getName());
			pstmt.setString(2, u.getEmail());
			pstmt.setLong(3, u.getPhone());
			pstmt.setString(4, u.getPassword());

			int res = pstmt.executeUpdate();
			if (res > 0) {
				return true;
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return false;
	}

	public User login(String email, String password) {
		User user=null;
		try {
			
			String sql = "select * from user where email=? and password=?";
			PreparedStatement pstmt = con.prepareStatement(sql);
			pstmt.setString(1, email);
			pstmt.setString(2, password);
			ResultSet res = pstmt.executeQuery();
			while (res.next()) {
				User user1 = new User();
				user1.setId(res.getInt(1));
				user1.setName(res.getString(2));
				user1.setEmail(res.getString(3));
				user1.setPhone(res.getLong(4));
				user1.setPassword(res.getString(5));
				user=user1;
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}

		return user;
	}
	
	public boolean updateAccount(User u) {
		
		try {
			String save = "update user set name=?, email=?, phone=?, password=? where id=?";
			PreparedStatement pstmt = DbConnection.getconnection().prepareStatement(save);

			
			pstmt.setString(1, u.getName());
			pstmt.setString(2, u.getEmail());
			pstmt.setLong(3, u.getPhone());
			pstmt.setString(4, u.getPassword());
			pstmt.setInt(5, u.getId());
			int res = pstmt.executeUpdate();

			if (res > 0) {
				return true;
			}

		} catch (SQLException e1) {
			// TODO Auto-generated catch block
			e1.printStackTrace();
		}
		return false;
		
	}
	
	
}
