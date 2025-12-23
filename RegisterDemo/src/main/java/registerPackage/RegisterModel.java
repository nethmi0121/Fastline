package registerPackage;

public class RegisterModel {
	private int ID;
	private String name;
	private String nic;
	private String dob;
	private String email;
	private String phoneNumber;
	private String username;
	private String password;
	
	public RegisterModel(int iD, String name, String nic, String dob, String email, String phoneNumber, String username,
			String password) {
		super();
		ID = iD;
		this.name = name;
		this.nic = nic;
		this.dob = dob;
		this.email = email;
		this.phoneNumber = phoneNumber;
		this.username = username;
		this.password = password;
	}
	
	//Encapsulation : Public getter and setter methods to control access
	public int getID() {
		return ID;
	}

	public void setID(int iD) {
		ID = iD;
	}

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public String getNic() {
		return nic;
	}

	public void setNic(String nic) {
		this.nic = nic;
	}

	public String getDob() {
		return dob;
	}

	public void setDob(String dob) {
		this.dob = dob;
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public String getPhoneNumber() {
		return phoneNumber;
	}

	public void setPhoneNumber(String phoneNumber) {
		this.phoneNumber = phoneNumber;
	}

	public String getUsername() {
		return username;
	}

	public void setUsername(String username) {
		this.username = username;
	}

	public String getPassword() {
		return password;
	}

	public void setPassword(String password) {
		this.password = password;
	}
	
	

}
