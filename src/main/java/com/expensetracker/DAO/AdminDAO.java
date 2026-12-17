
package com.expensetracker.DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Date;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

import com.expensetracker.util.DBConnection;

public class AdminDAO {

    // 1. Total users
    public int getTotalUsers() throws Exception {
        String sql = "SELECT COUNT(*) FROM users";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            if (rs.next()) {
                return rs.getInt(1);
            }
        }
        return 0;
    }

    // 2. Total expenses
    public int getTotalExpenses() throws Exception {
        String sql = "SELECT COUNT(*) FROM expenses";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            if (rs.next()) {
                return rs.getInt(1);
            }
        }
        return 0;
    }

    // 3. Total expense amount
    public double getTotalAmount() throws Exception {
        String sql = "SELECT COALESCE(SUM(amount), 0) FROM expenses";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            if (rs.next()) {
                return rs.getDouble(1);
            }
        }
        return 0;
    }

    // 4. Get all users
    public List<Map<String, Object>> getAllUsers() throws Exception {
        List<Map<String, Object>> users = new ArrayList<>();

        String sql = "SELECT id, name, email FROM users ORDER BY id";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Map<String, Object> user = new LinkedHashMap<>();

                user.put("id", rs.getInt("id"));
                user.put("name", rs.getString("name"));
                user.put("email", rs.getString("email"));

                users.add(user);
            }
        }

        return users;
    }

    // 5. Get one user
    public Map<String, Object> getUserById(int id) throws Exception {
        String sql = "SELECT id, name, email FROM users WHERE id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Map<String, Object> user = new LinkedHashMap<>();

                    user.put("id", rs.getInt("id"));
                    user.put("name", rs.getString("name"));
                    user.put("email", rs.getString("email"));

                    return user;
                }
            }
        }

        return null;
    }

    // 6. Update user
    public void updateUser(int id, String name, String email)
            throws Exception {

        String sql = "UPDATE users SET name = ?, email = ? WHERE id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, name);
            ps.setString(2, email);
            ps.setInt(3, id);

            ps.executeUpdate();
        }
    }

    // 7. Delete user and their expenses
    public void deleteUser(int id) throws Exception {
        try (Connection con = DBConnection.getConnection()) {
            con.setAutoCommit(false);

            try {
                String sql1 = "DELETE FROM expenses WHERE user_id = ?";

                try (PreparedStatement ps = con.prepareStatement(sql1)) {
                    ps.setInt(1, id);
                    ps.executeUpdate();
                }

                String sql2 = "DELETE FROM users WHERE id = ?";

                try (PreparedStatement ps = con.prepareStatement(sql2)) {
                    ps.setInt(1, id);
                    ps.executeUpdate();
                }

                con.commit();

            } catch (Exception e) {
                con.rollback();
                throw e;
            } finally {
                con.setAutoCommit(true);
            }
        }
    }

    // 8. Add expense for a selected user
    public void addExpense(int userId, String title, double amount,
            String category, Date expenseDate, String description)
            throws Exception {

        String sql = "INSERT INTO expenses "
                + "(user_id, title, amount, category, expense_date, description) "
                + "VALUES (?, ?, ?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userId);
            ps.setString(2, title);
            ps.setDouble(3, amount);
            ps.setString(4, category);
            ps.setDate(5, expenseDate);
            ps.setString(6, description);

            ps.executeUpdate();
        }
    }

    // 9. Get all expenses with user names
    public List<Map<String, Object>> getAllExpenses() throws Exception {
        List<Map<String, Object>> expenses = new ArrayList<>();

        String sql = "SELECT e.id, e.user_id, u.name, e.title, "
                + "e.amount, e.category, e.expense_date, e.description "
                + "FROM expenses e LEFT JOIN users u "
                + "ON e.user_id = u.id ORDER BY e.id DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Map<String, Object> expense = new LinkedHashMap<>();

                expense.put("id", rs.getInt("id"));
                expense.put("user_id", rs.getInt("user_id"));
                expense.put("name", rs.getString("name"));
                expense.put("title", rs.getString("title"));
                expense.put("amount", rs.getDouble("amount"));
                expense.put("category", rs.getString("category"));
                expense.put("expense_date", rs.getDate("expense_date"));
                expense.put("description", rs.getString("description"));

                expenses.add(expense);
            }
        }

        return expenses;
    }

    // 10. Get one expense
    public Map<String, Object> getExpenseById(int id) throws Exception {
        String sql = "SELECT * FROM expenses WHERE id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Map<String, Object> expense = new LinkedHashMap<>();

                    expense.put("id", rs.getInt("id"));
                    expense.put("user_id", rs.getInt("user_id"));
                    expense.put("title", rs.getString("title"));
                    expense.put("amount", rs.getDouble("amount"));
                    expense.put("category", rs.getString("category"));
                    expense.put("expense_date", rs.getDate("expense_date"));
                    expense.put("description", rs.getString("description"));

                    return expense;
                }
            }
        }

        return null;
    }

    // 11. Update expense
    public void updateExpense(int id, String title, double amount,
            String category, Date expenseDate, String description)
            throws Exception {

        String sql = "UPDATE expenses SET title = ?, amount = ?, "
                + "category = ?, expense_date = ?, description = ? "
                + "WHERE id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, title);
            ps.setDouble(2, amount);
            ps.setString(3, category);
            ps.setDate(4, expenseDate);
            ps.setString(5, description);
            ps.setInt(6, id);

            ps.executeUpdate();
        }
    }

    // 12. Delete expense
    public void deleteExpense(int id) throws Exception {
        String sql = "DELETE FROM expenses WHERE id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);
            ps.executeUpdate();
        }
    }

 // 13. Add user
 public void addUser(String name, String email, String password)
         throws Exception {

     String sql = "INSERT INTO users (name, email, password) VALUES (?, ?, ?)";

     try (Connection con = DBConnection.getConnection();
          PreparedStatement ps = con.prepareStatement(sql)) {

         ps.setString(1, name);
         ps.setString(2, email);
         ps.setString(3, password);

         ps.executeUpdate();
     }
 }

}
