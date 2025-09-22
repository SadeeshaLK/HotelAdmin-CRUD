// Fixed and unified AdminLoginServlet.java
package Controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.*;

@WebServlet("/adminLogin")
public class AdminLoginServlet extends HttpServlet {

    private static final String ADMIN_FILE_PATH = "/WEB-INF/Data/admin.txt";
    private static final String ERROR_INVALID_CREDENTIALS = "InvalidCredentials";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        String userID = request.getParameter("userID");
        String password = request.getParameter("password");

        if (userID == null || password == null || userID.trim().isEmpty() || password.trim().isEmpty()) {
            redirectWithError(response, ERROR_INVALID_CREDENTIALS);
            return;
        }

        userID = userID.trim();
        password = password.trim();

        boolean isValid;
        try {
            isValid = authenticateUser(userID, password, request);
        } catch (ServletException e) {
            e.printStackTrace();
            redirectWithError(response, ERROR_INVALID_CREDENTIALS);
            return;
        }

        if (isValid) {
            HttpSession session = request.getSession(true);
            session.setAttribute("adminID", userID);
            session.setMaxInactiveInterval(30 * 60);
            response.sendRedirect("Dashboard.jsp");
        } else {
            redirectWithError(response, ERROR_INVALID_CREDENTIALS);
        }
    }

    private boolean authenticateUser(String userID, String password, HttpServletRequest request) throws ServletException {
        String filePath = getServletContext().getRealPath(ADMIN_FILE_PATH);

        try (BufferedReader reader = new BufferedReader(new FileReader(filePath))) {
            String line;

            while ((line = reader.readLine()) != null) {
                String[] parts = line.split(",");
                if (parts.length == 2 && parts[0].trim().equalsIgnoreCase(userID) && parts[1].trim().equals(password)) {
                    return true;
                }
            }
        } catch (IOException e) {
            throw new ServletException("Error accessing admin file", e);
        }
        return false;
    }

    private void redirectWithError(HttpServletResponse response, String errorCode) throws IOException {
        response.sendRedirect("Login.jsp?error=" + errorCode);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html");
        response.getWriter().println("<h2>AdminLoginServlet is running. Please POST credentials.</h2>");
    }
}
