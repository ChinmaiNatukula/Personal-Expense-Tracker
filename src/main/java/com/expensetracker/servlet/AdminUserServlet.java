
package com.expensetracker.servlet;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.expensetracker.DAO.AdminDAO;

@WebServlet("/admin-users")
public class AdminUserServlet extends HttpServlet {

    private AdminDAO dao = new AdminDAO();

    private boolean checkAdmin(HttpServletRequest request,
                               HttpServletResponse response)
            throws IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("admin") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return false;
        }

        return true;
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        if (!checkAdmin(request, response)) {
            return;
        }

        String action = request.getParameter("action");

        try {

            if ("add".equals(action)) {

                request.getRequestDispatcher(
                    "/WEB-INF/views/add-user.jsp"
                ).forward(request, response);

                return;
            }

            if ("edit".equals(action)) {

                int id = Integer.parseInt(request.getParameter("id"));

                request.setAttribute("user", dao.getUserById(id));

                request.getRequestDispatcher(
                    "/WEB-INF/views/edit-user.jsp"
                ).forward(request, response);

                return;
            }

            request.setAttribute("users", dao.getAllUsers());

            request.getRequestDispatcher(
                "/WEB-INF/views/admin-users.jsp"
            ).forward(request, response);

        } catch (Exception e) {
            throw new ServletException("Unable to load users", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        if (!checkAdmin(request, response)) {
            return;
        }

        request.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");

        try {

            if ("add".equals(action)) {

                String name = request.getParameter("name");
                String email = request.getParameter("email");
                String password = request.getParameter("password");

                if (name == null || name.trim().isEmpty()
                        || email == null || email.trim().isEmpty()
                        || password == null || password.isEmpty()) {

                    throw new ServletException("All fields are required.");
                }

                dao.addUser(name.trim(), email.trim(), password);

                response.sendRedirect(
                    request.getContextPath() + "/admin-users?message=added"
                );

            } else if ("update".equals(action)) {

                int id = Integer.parseInt(request.getParameter("id"));

                String name = request.getParameter("name");
                String email = request.getParameter("email");

                if (name == null || name.trim().isEmpty()
                        || email == null || email.trim().isEmpty()) {

                    throw new ServletException("Name and email are required.");
                }

                dao.updateUser(id, name.trim(), email.trim());

                response.sendRedirect(
                    request.getContextPath() + "/admin-users?message=updated"
                );

            } else if ("delete".equals(action)) {

                int id = Integer.parseInt(request.getParameter("id"));

                dao.deleteUser(id);

                response.sendRedirect(
                    request.getContextPath() + "/admin-users?message=deleted"
                );

            } else {

                response.sendError(
                    HttpServletResponse.SC_BAD_REQUEST,
                    "Invalid action"
                );
            }

        } catch (NumberFormatException e) {

            throw new ServletException("Invalid user ID.", e);

        } catch (Exception e) {

            throw new ServletException("Unable to process user.", e);
        }
    }
}
