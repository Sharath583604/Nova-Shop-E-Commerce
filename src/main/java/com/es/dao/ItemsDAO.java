package com.es.dao;

import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.es.dto.Item;
import com.es.util.DbConnection;

public class ItemsDAO {
	Connection con = DbConnection.getconnection();

	public List<Item> getItemByCategory(int catid) {
		List<Item> list = new ArrayList();
		try {
			String sql = "select * from shoppinglist where categoryid=?";
			PreparedStatement pstmt = con.prepareStatement(sql);
			pstmt.setInt(1, catid);
			ResultSet res = pstmt.executeQuery();

			while (res.next()) {
				Item item1 = new Item();
				item1.setId(res.getInt(1));
				item1.setItemName(res.getString(2));
				item1.setPrice(res.getDouble(3));
				item1.setCatid(res.getInt(4));
				item1.setRatings(res.getInt(5));
				item1.setQuantity(res.getInt(6));
				item1.setImage("C:\\Users\\shara\\Downloads\\Project images\\"+res.getString(9));
				list.add(item1);
			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return list;
	}
	
	public Item getItemById(int pid) throws FileNotFoundException, IOException {
		Item item =null; 
		try {
			String sql = "select * from shoppinglist where id=?";
			PreparedStatement pstmt = con.prepareStatement(sql);
			pstmt.setInt(1, pid);
			ResultSet res = pstmt.executeQuery();

			while (res.next()) {
				Item item1 = new Item();
				item1.setId(res.getInt(1));
				item1.setItemName(res.getString(2));
				item1.setPrice(res.getDouble(3));
				item1.setCatid(res.getInt(4));
				item1.setRatings(res.getInt(5));
				item1.setQuantity(res.getInt(6));
				item1.setImage("image/"+res.getString(9));
				item=item1;
			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return item;
	}

}
