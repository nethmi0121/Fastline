package registerPackage;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {
	//database connection
	//Encapsulation: Using for protective information
	private static String url = "jdbc:mysql://localhost:3306/train";
	private static String user = "root";
	private static String pass = "bbsign";
	
	private static Connection con;
	
	//checking the database connection	
	public static Connection getConnection() {
	try {
		Class.forName("com.mysql.jdbc.Driver");
		con = DriverManager.getConnection(url,user,pass);		
	}
	catch(Exception e) {
		System.out.println("Database not connected!");
	}
	return con;
	}
}
