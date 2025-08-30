/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package NewUser;

import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import NewUser.User;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.annotation.WebServlet;
/**
 *
 * @author abhi
 */
@WebServlet(name = "AddManagerServlet", urlPatterns = {"/AddManagerServlet"})
public class AddManagerServlet extends HttpServlet {

    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
    }

   
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String ManagerName=request.getParameter("managerName");
        String ManagerEmail=request.getParameter("ManagerEmail");
        String BranchName=request.getParameter("bname");
        User newUser=new User();
        HttpSession session = request.getSession(false);
        int result=newUser.addManager(ManagerName,ManagerEmail,BranchName);
        if(result==1)
        {
            session.setAttribute("message", "Branch issue: doesnot exists");
        }
        else if(result==2)
        {
            session.setAttribute("message", "Email issue: already registered");
        }
        else if(result==3)
        {
            session.setAttribute("message", "New Manager added succesfully");
        }
        else if(result==4)
        {
            session.setAttribute("message","Some issue with database");
        }
        response.sendRedirect("AddManager.jsp");
    }
    
    
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
