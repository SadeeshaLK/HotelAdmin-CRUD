// Fixed AdminSignupServlet.java
package Controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.*;

@WebServlet("/adminSignup")
public class AdminSignupServlet extends HttpServlet {

    private static final String ADMIN_FILE_PATH = "/WEB-INF/Data/admin.txt";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        String userID = request.getParameter("userID");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");

        if (userID == null || password == null || confirmPassword == null ||
                userID.trim().isEmpty() || password.trim().isEmpty() || confirmPassword.trim().isEmpty()) {
            response.sendRedirect("Signup.jsp?error=MissingFields");
            return;
        }

        userID = userID.trim();
        password = password.trim();
        confirmPassword = confirmPassword.trim();

        if (!isValidUserID(userID)) {
            response.sendRedirect("Signup.jsp?error=InvalidUserID");
            return;
        }

        if (!password.equals(confirmPassword)) {
            response.sendRedirect("Signup.jsp?error=PasswordMismatch");
            return;
        }

        if (!isValidPassword(password)) {
            response.sendRedirect("Signup.jsp?error=InvalidPassword");
            return;
        }

        if (userExists(userID, request)) {
            response.sendRedirect("Signup.jsp?error=UserExists");
            return;
        }

        if (saveNewAdmin(userID, password, request)) {
            response.sendRedirect("Login.jsp");
        } else {
            response.sendRedirect("Signup.jsp?error=ServerError");
        }
    }

    private boolean isValidUserID(String userID) {
        return userID.matches("^[A-Za-z]{2}[0-9]{3}$");
    }

    private boolean isValidPassword(String password) {
        return password.length() == 6 &&
                password.matches(".*\\d.*") &&
                password.matches(".*[^a-zA-Z0-9].*");
    }

    private boolean userExists(String userID, HttpServletRequest request) throws ServletException {
        String filePath = getServletContext().getRealPath(ADMIN_FILE_PATH);
        try (BufferedReader reader = new BufferedReader(new FileReader(filePath))) {
            String line;
            while ((line = reader.readLine()) != null) {
                String[] parts = line.split(",");
                if (parts.length > 0 && parts[0].trim().equalsIgnoreCase(userID)) {
                    return true;
                }
            }
        } catch (IOException e) {
            throw new ServletException("Error checking existing user", e);
        }
        return false;
    }

    private boolean saveNewAdmin(String userID, String password, HttpServletRequest request) throws ServletException {
        String filePath = getServletContext().getRealPath(ADMIN_FILE_PATH);
        try (BufferedWriter writer = new BufferedWriter(new FileWriter(filePath, true))) {
            writer.write(userID + "," + password);
            writer.newLine();
            return true;
        } catch (IOException e) {
            throw new ServletException("Error saving new admin", e);
        }
    }
}