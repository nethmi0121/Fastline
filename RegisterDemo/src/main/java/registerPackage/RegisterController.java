package registerPackage;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

//Use association to handle user details with RegisterModel
public class RegisterController {
	
	//Encapsulation : Private variables to store database connection objects and control access to them
	private static boolean isSuccess;
	private static Connection con = null;
	private static Statement stmt = null;
	private static ResultSet rs = null;
	
	//insert data
	public static boolean insertdata(String name, String nic, String dob, String email, String phoneNumber, String username, String password) {
		boolean isSuccess = false;
		try {
			con = DBConnection.getConnection();
			stmt = con.createStatement();
			
			//SQL insert query
			String sql = "insert into registeredusers values(0,'"+name+"','"+nic+"','"+dob+"','"+email+"','"+phoneNumber+"','"+username+"','"+password+"')";
			int rs = stmt.executeUpdate(sql);
			
			//check if data is inserted successfully
			if(rs>0) {
				isSuccess = true;
			}
			else {
				isSuccess = false;
			}
			} catch (Exception e) {
				e.printStackTrace();
			}
		return isSuccess;
	}
	
	//get users by ID
	public static List<RegisterModel> getById (String id){
		int convertedID = Integer.parseInt(id);
		
		ArrayList <RegisterModel> reg = new ArrayList<>();
		
		try {
			con = DBConnection.getConnection();
			stmt = con.createStatement();
			
			//SQL select query to fetch data by ID
			String sql = "select * from registeredusers where id '"+convertedID+"'";
			
			rs = stmt.executeQuery(sql);
			
			// Iterate over result set and add to the list
			while(rs.next()) {
				int ID = rs.getInt(1);
				String name = rs.getString(2);
				String nic = rs.getString(3);
				String dob = rs.getString(4);
				String email = rs.getString(5);
				String phoneNumber = rs.getString(6);
				String username = rs.getString(7);
				String password = rs.getString(8);
				
				RegisterModel rk = new RegisterModel(ID, name, nic, dob, email, phoneNumber, username, password);
				reg.add(rk);
			}
		}
		catch (Exception e) {
			e.printStackTrace();
		}
		return reg;
	}
	
	// Get all registered users
	public static List<RegisterModel> getAllUsers(){
		ArrayList<RegisterModel> users = new ArrayList<>();
		try {
			con = DBConnection.getConnection();
			stmt = con.createStatement();
			
			// SQL select query to fetch all users
			String sql = "select * from registeredusers";
			
			rs = stmt.executeQuery(sql);
			
			// Iterate over result set and add to the list
			while(rs.next()) {
				int ID = rs.getInt(1);
				String name = rs.getString(2);
				String nic = rs.getString(3);
				String dob = rs.getString(4);
				String email = rs.getString(5);
				String phoneNumber = rs.getString(6);
				String username = rs.getString(7);
				String password = rs.getString(8);
				
				RegisterModel rk = new RegisterModel(ID, name, nic, dob, email, phoneNumber, username, password);
				users.add(rk);
			}
		}
		catch (Exception e) {
			e.printStackTrace();
		}
		return users;
	}
	
	// Update user data
	public static boolean updatedata(String ID, String name, String nic, String dob, String email, String phoneNumber, String username, String password) {
		try {
			con = DBConnection.getConnection();
			stmt = con.createStatement();
			
			// SQL update query to update user data
			String sql = "update registeredusers set name='"+name+"', nic='"+nic+"', dob='"+dob+"', email='"+email+"', phoneNumber='"+phoneNumber+"', username='"+username+"', password='"+password+"'"
			+ "where ID='"+ID+"'";
			
			// Execute update 
			int rs = stmt.executeUpdate(sql);
			
			//check success
			if(rs > 0) {
				isSuccess = true;
			}
			else {
				isSuccess = false;
			}
		}
		catch (Exception e) {
			e.printStackTrace();
		}
		
		return isSuccess;
	}
	
	// Delete user data by ID
	public static boolean deletedata(String ID) {
		int convID = 0;
		try {
			convID = Integer.parseInt(ID); // Convert ID to integer
		} 
		catch(NumberFormatException e) {
			e.printStackTrace(); //checking for errors
		}
		
		try {
			con = DBConnection.getConnection();
			stmt = con.createStatement();
			
			// SQL delete query to remove user by ID
			String sql = "delete from registeredusers where ID = '"+convID+"'";
			int rs = stmt.executeUpdate(sql);
			
			// Check if deletion is successful
			if(rs>0) {
				isSuccess = true;
			}
			else {
				isSuccess = false;
			}
		}
		catch (Exception e) {
			e.printStackTrace();
		}
		
		return isSuccess;
	}
}
