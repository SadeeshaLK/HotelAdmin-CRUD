package Model;

public abstract class User {
    private int userID;
    private String userName;
    private String password;
    private String name;
    private String email;
    private String mobileNumber;
    private String role;

    public User(int userID, String userName, String password, String email, String mobileNumber, String name) {
        this.userID = userID;
        this.userName = userName;
        this.password = password;
        this.email = email;
        this.name = name;
        this.mobileNumber = mobileNumber;

    }

    public int getUserID() {
        return userID;
    }
    public void setUserID(int userID) {
        this.userID = userID;
    }
    public String getUserName() {
        return userName;
    }
    public void setUserName(String userName) {
        this.userName = userName;
    }
    public String getPassword() {
        return password;
    }
    public void setPassword(String password) {
        this.password = password;
    }
    public String getName() {
        return name;
    }
    public void setName(String name) {
        this.name = name;
    }
    public String getEmail() {
        return email;
    }
    public void setEmail(String email) {
        this.email = email;
    }
    public String getMobileNumber() {
        return mobileNumber;
    }
    public void setMobileNumber(String mobileNumber) {
        this.mobileNumber = mobileNumber;
    }

    public String getRole() {
        return role;
    }

    public  abstract String getUserType();

    @Override
    public String toString() {
        return userID +","+userName+","+password+","+email+","+name+","+mobileNumber+","+getUserType();
    }

}


