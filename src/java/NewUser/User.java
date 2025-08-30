/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package NewUser;

import java.sql.*;
import DataBaseConn.dbConnection;
import java.time.format.DateTimeFormatter;
import java.util.List;
import java.util.ArrayList;
import java.util.Map;
import java.util.HashMap;
/**
 *
 * @author abhi
 */
public class User {

    private static String email = "Abhishek@sjec.ac.in";
    private static String password = "Abhi123";

    public String getAdminPassword() {
        return password;
    }

    public String getAdminemail() {
        return email;
    }

    public Boolean Login(String Email, String Pass, String field) {
        Boolean success = false;
        String query = "SELECT 1 FROM " + field + " WHERE EmailId=? AND Password=?";

        try ( Connection con = dbConnection.getConnection();  PreparedStatement ps = con.prepareStatement(query)) {
            ps.setString(1, Email);
            ps.setString(2, Pass);
            ResultSet r = ps.executeQuery();
            if (r.next()) {
                success = true;
            } else {
                success = false;
            }

        } catch (SQLException e) {
            System.out.println(e);
            success = false;
        }
        return success;
    }

    public Boolean BranchExists(String Bname, int id) {
        String query = "SELECT 1 FROM Branch WHERE BranchName=? OR BranchID=?";
        try ( Connection con = dbConnection.getConnection();  PreparedStatement ps = con.prepareStatement(query)) {
            ps.setString(1, Bname);
            ps.setInt(2, id);
            ResultSet r = ps.executeQuery();
            return r.next();
        } catch (SQLException e) {
            System.out.println(e);
            return true;
        }
    }

    public Boolean addBranch(String Bname, String id, String Location) {
        String query = "INSERT INTO Branch (BranchName,BranchID,BranchLocation) VALUES (?,?,?)";
        Boolean res = false;
        int IntegerID=Integer.parseInt(id);
        if (BranchExists(Bname, IntegerID)) {
            res = true;
        } else {
            try ( Connection con = dbConnection.getConnection();  PreparedStatement ps = con.prepareStatement(query)) {

                ps.setString(1, Bname);
                ps.setInt(2, IntegerID);
                ps.setString(3, Location);
                ps.executeUpdate();

            } catch (SQLException e) {
                System.out.println(e);
            }
            res = false;
        }
        return res;
    }
    
    
    
    //Manager
    
    
    public int newManagerID()
    {
        String Query="SELECT MAX(ManagerID) FROM Manager";
        try(Connection conn=dbConnection.getConnection();PreparedStatement ps=conn.prepareStatement(Query);ResultSet result=ps.executeQuery();)
        {
            if (result.next())
            {
                return result.getInt(1)+1;
            }
        }
        catch(SQLException e)
        {
            System.out.println(e);
        }
        return 1;
    }
    public int BranchIDfromBranchName(String BranchName)
    {
        String Query="SELECT BranchID from Branch WHERE BranchName=?";
        try(Connection con=dbConnection.getConnection();PreparedStatement ps=con.prepareStatement(Query))
        {
            ps.setString(1,BranchName);
            ResultSet r=ps.executeQuery();
            if(r.next())
            {
                return r.getInt("BranchID");
            }
        }
        catch(SQLException e)
        {
            System.out.println(e);
        }
        return 0;
    }
    public int addManager(String Mname,String Email,String Bname){
        String query="INSERT INTO Manager (ManagerName,ManagerID,EmailId,Password,BranchID) VALUES (?,?,?,?,?)";
        int ManagerID=newManagerID();
        int bid=BranchIDfromBranchName(Bname);
        int ManagerExistss=ManagerExists(Email);
        
        if(bid==0)
        {
            System.out.println("Branch Doesnot exists");
            return 1;
        }
        if(ManagerExistss==2)
        {
            System.out.println("Email is already registered");
            return 2;
        }
        try(Connection con=dbConnection.getConnection();PreparedStatement ps=con.prepareStatement(query))
        {
            ps.setString(1,Mname);
            ps.setInt(2,ManagerID);
            ps.setString(3,Email);
            ps.setString(4,password);
            ps.setInt(5,bid);
            ps.executeUpdate();
            return 3;
            
            
        }
        catch(SQLException e)
        {
            System.out.println(e);
            return 4;
        }
        
    }
    public static int ManagerExists(String Email)
    {
        
        String query1="SELECT 1 FROM Manager WHERE EmailId=?";
        
        try(Connection co=dbConnection.getConnection();PreparedStatement ps1=co.prepareStatement(query1))
        {
            ps1.setString(1,Email);
            ResultSet r=ps1.executeQuery();
            Boolean errorEmail= r.next();
            if(errorEmail==true)
            {
                return 2;
            }
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
        return 0;
    }
    
    
    
    public int getCustomerId()
    {
        String Query="SELECT MAX(CustomerID) FROM Customer";
        try(Connection conn=dbConnection.getConnection();PreparedStatement ps=conn.prepareStatement(Query);ResultSet result=ps.executeQuery();)
        {
            if (result.next())
            {
                return result.getInt(1)+1;
            }
        }
        catch(SQLException e)
        {
            System.out.println(e);
        }
        return 1;
    }
    public int getCustomerIDFromEmail(String email)
    {
        String Query="SELECT CustomerID FROM Customer WHERE EmailId=?";
        try(Connection co=dbConnection.getConnection();PreparedStatement ps=co.prepareStatement(Query))
        {
            ps.setString(1,email.trim());
            ResultSet result=ps.executeQuery();
            if(result.next())
            {
                return result.getInt("CustomerID");
            }
            else {
                System.out.println("customer not registered with "+email);
                return -1;
            }
        }
        catch(SQLException e)
        {
            System.out.println(e);
        }
        return -1;
    }
    public void UpdateSinglefield(int customerID,String Field,String newValue)
    {
        String QUERY="UPDATE Customer SET "+Field+" =? WHERE CustomerID=?";
        try(Connection con=dbConnection.getConnection();PreparedStatement ps=con.prepareStatement(QUERY))
        {
            ps.setString(1,newValue);
            ps.setInt(2,customerID);
            int rows = ps.executeUpdate();
            if (rows > 0) {
                System.out.println(Field + " updated successfully.");
            } else {
                System.out.println("Customer not found.");
            }
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
    }
    public void updateEmail(int customerID,String newEmail)
    {
        UpdateSinglefield(customerID,"EmailId",newEmail);
    }
    public void updatePhoneNumber(int customerID,long newPhoneNumber)
    {
        UpdateSinglefield(customerID,"CustomerphoneNumber",String.valueOf(newPhoneNumber));
    }

    public int addCustomer(String CustomerName,String CustomerEmail,long CustomerphoneNumber,int ManagerID,String Password)
    {
        String Query="INSERT INTO Customer(CustomerID,CustomerName,EmailId,CustomerphoneNumber,ManagerID,Password) VALUES(?,?,?,?,?,?)";
        int CustomerID=getCustomerId();
        try(Connection conn=dbConnection.getConnection();PreparedStatement ps=conn.prepareStatement(Query))
        {
                ps.setInt(1,CustomerID);
                ps.setString(2,CustomerName);
                ps.setString(3,CustomerEmail.trim());
                ps.setLong(4,CustomerphoneNumber);
                ps.setInt(5,ManagerID);
                ps.setString(6,Password);
                ps.executeUpdate();

        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
        return CustomerID;
    }
    public Boolean CheckCustomers(String Email)
    {
        String Query="SELECT 1 FROM Customer WHERE EmailId=?";
        try(Connection con=dbConnection.getConnection();PreparedStatement ps=con.prepareStatement(Query))
        {
            ps.setString(1,Email);
            ResultSet RES=ps.executeQuery();
            return RES.next();
        }
        catch(SQLException e)
        {
            System.out.println(e);
            return false;
        }
    }
    public Boolean CheckingCustomers(long phonenumber)
    {
        String Query="SELECT 1 FROM Customer WHERE CustomerphoneNumber=?";
        try(Connection con=dbConnection.getConnection();PreparedStatement ps=con.prepareStatement(Query))
        {
            ps.setLong(1,phonenumber);
            ResultSet RES=ps.executeQuery();
            return RES.next();
        }
        catch(SQLException e)
        {
            System.out.println(e);
            return false;
        }
    }
    public Boolean checkCustomerExists(String customname,String customemail,String customPassword)
    {
        String QUERY="SELECT 1 FROM Customer WHERE CustomerName=? AND EmailId=? AND Password=?";
        Boolean sucess=false;
        try(Connection con=dbConnection.getConnection();PreparedStatement ps=con.prepareStatement(QUERY))
        {
            ps.setString(1,customname);
            ps.setString(2,customemail);
            ps.setString(3,customPassword);
            ResultSet res=ps.executeQuery();
            if(res.next()==true)
            {
                sucess=true;
            }
            else {
                sucess=false;
            }
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
        return sucess;
    }
    public int getManagerIDfromEmail(String Nemail)
    {
        String Query="SELECT ManagerID FROM Manager WHERE EmailId=?";
        try(Connection conn=dbConnection.getConnection();PreparedStatement ps=conn.prepareStatement(Query))
        {
            ps.setString(1,Nemail);
            
           ResultSet result= ps.executeQuery();
           if(result.next())
           {
              return result.getInt(1);
           }

        }
        catch (SQLException e)
        {
            System.out.println(e);
        }
        return -1;
    }
    
    public String getManagerName(int ID)
    {
        String Query="SELECT ManagerName FROM Manager WHERE ManagerID=?";
        try(Connection conn=dbConnection.getConnection();PreparedStatement ps=conn.prepareStatement(Query))
        {
            ps.setInt(1,ID);
         
           ResultSet result= ps.executeQuery();
           if(result.next())
           {
              return result.getString("ManagerName");
           }

        }
        catch (SQLException e)
        {
            System.out.println(e);
        }
        return null;
    }
    public int getAccountID()
    {
        String Query="SELECT MAX(AccountID) FROM Account";
        try(Connection conn=dbConnection.getConnection();PreparedStatement ps=conn.prepareStatement(Query);ResultSet result=ps.executeQuery();)
        {
            if (result.next())
            {
                return result.getInt(1)+1;
            }
        }
        catch(SQLException e)
        {
            System.out.println(e);
        }
        return 1;
    }

    public Boolean createAccount(int CustomerID,String type,Double initialBalance)
    {
         String Query="INSERT INTO Account(AccountID,AccountType,InitialBalance,CustomerID) VALUES (?,?,?,?)";
         int AccountID=getAccountID();
         try(Connection con=dbConnection.getConnection();PreparedStatement ps=con.prepareStatement(Query))
         {
             ps.setInt(1,AccountID);
             ps.setString(2,type);
             ps.setDouble(3,initialBalance);
             ps.setInt(4,CustomerID);
             ps.executeUpdate();
             return true;
         }
         catch (SQLException e)
         {
             System.out.println(e);
         }
         return false;
    }

    public int GetAccountIDFromCustomerId(int CustomerID)
    {
        String Query="SELECT AccountID FROM Account WHERE CustomerID=?";
        try(Connection con=dbConnection.getConnection();PreparedStatement ps=con.prepareStatement(Query))
        {
            ps.setInt(1,CustomerID);
            ResultSet result=ps.executeQuery();
            if(result.next())
            {
                return result.getInt(1);
            }
        }
        catch(SQLException e)
        {
            System.out.println(e);
        }
        return -1;
    }

    public Double getBalance(int AccID)
    {
        String Query="SELECT InitialBalance FROM Account WHERE AccountID=?";
        try(Connection con=dbConnection.getConnection();PreparedStatement ps=con.prepareStatement(Query))
        {
            ps.setInt(1,AccID);
            ResultSet result=ps.executeQuery();
            if(result.next())
            {
                return result.getDouble("InitialBalance");
            }
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
        return -1.0;
    }
    public int Transaction(int AccID,String Type,Double amount)
    {
        Double balance=getBalance(AccID);
        if(balance==-1)
        {
            return 0;
        }
        if(Type.equals("Withdraw"))
        {
            if(amount>balance)
            {
                return 1;
            }
            else {
                Double newBalance=balance-amount;
                String Query="INSERT INTO Transaction (TransactionType,AccountID,Amount) VALUES(?,?,?)";
                String Query1="UPDATE Account SET InitialBalance=? WHERE AccountID=?";
                try(Connection con=dbConnection.getConnection();PreparedStatement ps=con.prepareStatement(Query))
                {
                    ps.setString(1,Type);
                    ps.setInt(2,AccID);
                    ps.setDouble(3,amount);
                    ps.executeUpdate();
                } catch (SQLException e) {
                    throw new RuntimeException(e);
                }

                try(Connection con1=dbConnection.getConnection();PreparedStatement ps1=con1.prepareStatement(Query1))
                {
                    ps1.setDouble(1,newBalance);
                    ps1.setInt(2,AccID);
                    ps1.executeUpdate();
                    
                }
                
                catch(SQLException e)
                {
                    System.out.println(e);
                    
                }
                return 2;
            }
        }
        else if(Type.equals("Deposit"))
        {
            Double AddBalance=balance+amount;
            String Query2="INSERT INTO Transaction (TransactionType,AccountID,Amount) VALUES(?,?,?)";
            String Query3="UPDATE Account SET InitialBalance=? WHERE AccountID=?";
            try(Connection con=dbConnection.getConnection();PreparedStatement ps=con.prepareStatement(Query2))
            {
                ps.setString(1,Type);
                ps.setInt(2,AccID);
                ps.setDouble(3,amount);
                ps.executeUpdate();
            } catch (SQLException e) {
                throw new RuntimeException(e);
            }

            try(Connection con1=dbConnection.getConnection();PreparedStatement ps1=con1.prepareStatement(Query3))
            {
                ps1.setDouble(1,AddBalance);
                ps1.setInt(2,AccID);
                ps1.executeUpdate();
                System.out.println("Current balance is "+AddBalance);
                
            }
            catch(SQLException e)
            {
                System.out.println(e);
            }
            return 3;
        }
        return 0;
    }

    public List<Map<String, String>> generateReport(String type, String muser, int accid) {
    List<Map<String, String>> transactions = new ArrayList<>();

    String date_condition;
    if (type.equalsIgnoreCase("Day")) {
        date_condition = "DATE(t.TransactionDate) = CURDATE()";
    } else if (type.equalsIgnoreCase("Month")) {
        date_condition = "MONTH(t.TransactionDate) = MONTH(CURDATE()) AND YEAR(t.TransactionDate) = YEAR(CURDATE())";
    } else {
        System.out.println("Invalid report type");
        return transactions; // return empty list
    }

    String query = "SELECT t.TransactionID, t.AccountID, t.TransactionType, t.Amount, t.TransactionDate " +
            "FROM Transaction t " +
            "JOIN Account a ON t.AccountID = a.AccountID " +
            "JOIN Customer c ON a.CustomerID = c.CustomerID " +
            "JOIN Manager m ON c.ManagerID = m.ManagerID " +
            "WHERE " + date_condition + " AND m.ManagerName = ? AND t.AccountID = ?";

    try (Connection conn = dbConnection.getConnection();
         PreparedStatement ps = conn.prepareStatement(query)) {

        ps.setString(1, muser);
        ps.setInt(2, accid);
        ResultSet rs = ps.executeQuery();

        while (rs.next()) {
            Map<String, String> txn = new HashMap<>();
            txn.put("TransactionID", String.valueOf(rs.getInt("TransactionID")));
            txn.put("AccountID", String.valueOf(rs.getInt("AccountID")));
            txn.put("TransactionType", rs.getString("TransactionType"));
            txn.put("Amount", String.format("₹%.2f", rs.getDouble("Amount")));

            Timestamp ts = rs.getTimestamp("TransactionDate");
            String formattedDate = ts.toLocalDateTime().format(DateTimeFormatter.ofPattern("dd-MM-yyyy HH:mm:ss"));
            txn.put("TransactionDate", formattedDate);

            transactions.add(txn);
        }

    } catch (SQLException e) {
        System.out.println("Database error: " + e.getMessage());
    }

    return transactions;
}

    
    public int getManagerIDfromCustomer(String email)
    {
        String Query="SELECT ManagerID FROM Customer WHERE EmailId=?";
        try(Connection co=dbConnection.getConnection();PreparedStatement ps=co.prepareStatement(Query))
        {
            ps.setString(1,email.trim());
            ResultSet result=ps.executeQuery();
            if(result.next())
            {
                return result.getInt("ManagerID");
            }
            else {
                System.out.println("customer not registered with "+email);
                return -1;
            }
        }
        catch(SQLException e)
        {
            System.out.println(e);
        }
        return -1;
    }
    
    public String getCustomerNamefromEmail(String email) {
    String query = "SELECT CustomerName FROM Customer WHERE EmailId = ?";
    
    try (Connection conn = dbConnection.getConnection();
         PreparedStatement ps = conn.prepareStatement(query)) {
        
        ps.setString(1, email.trim());
        ResultSet rs = ps.executeQuery();
        
        if (rs.next()) {
            return rs.getString("CustomerName");
        } else {
            return null;
        }
        
    } catch (Exception e) {
        e.printStackTrace(); // Always log exceptions
        return null;
    }
}

}



