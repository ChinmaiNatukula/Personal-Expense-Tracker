
package com.expensetracker.DAO;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import com.expensetracker.model.Expense;
import com.expensetracker.util.DBConnection;

public class ExpenseDAO {

    // CREATE: Add expense
    public boolean addExpense(Expense e) {

        String sql = "INSERT INTO expenses(user_id,title,amount,category,expense_date,description) VALUES(?,?,?,?,?,?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, e.getUserId());
            ps.setString(2, e.getTitle());
            ps.setDouble(3, e.getAmount());
            ps.setString(4, e.getCategory());
            ps.setDate(5, e.getExpenseDate());
            ps.setString(6, e.getDescription());

            return ps.executeUpdate() > 0;

        } catch (Exception ex) {
            ex.printStackTrace();
            return false;
        }
    }

    // READ: Get all expenses for one user
    public List<Expense> getExpenses(int userId) {

        List<Expense> list = new ArrayList<>();

        String sql = "SELECT * FROM expenses WHERE user_id=? ORDER BY expense_date DESC, id DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userId);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    Expense e = new Expense();

                    e.setId(rs.getInt("id"));
                    e.setUserId(rs.getInt("user_id"));
                    e.setTitle(rs.getString("title"));
                    e.setAmount(rs.getDouble("amount"));
                    e.setCategory(rs.getString("category"));
                    e.setExpenseDate(rs.getDate("expense_date"));
                    e.setDescription(rs.getString("description"));

                    list.add(e);
                }
            }

        } catch (Exception ex) {
            ex.printStackTrace();
        }

        return list;
    }

    // READ: Get one expense by ID and user ID
    public Expense getExpenseById(int id, int userId) {

        Expense e = null;

        String sql = "SELECT * FROM expenses WHERE id=? AND user_id=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);
            ps.setInt(2, userId);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    e = new Expense();

                    e.setId(rs.getInt("id"));
                    e.setUserId(rs.getInt("user_id"));
                    e.setTitle(rs.getString("title"));
                    e.setAmount(rs.getDouble("amount"));
                    e.setCategory(rs.getString("category"));
                    e.setExpenseDate(rs.getDate("expense_date"));
                    e.setDescription(rs.getString("description"));
                }
            }

        } catch (Exception ex) {
            ex.printStackTrace();
        }

        return e;
    }

    // UPDATE: Edit existing expense
    public boolean updateExpense(Expense e, int userId) {

        String sql = "UPDATE expenses SET title=?, amount=?, category=?, expense_date=?, description=? WHERE id=? AND user_id=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, e.getTitle());
            ps.setDouble(2, e.getAmount());
            ps.setString(3, e.getCategory());
            ps.setDate(4, e.getExpenseDate());
            ps.setString(5, e.getDescription());
            ps.setInt(6, e.getId());
            ps.setInt(7, userId);

            return ps.executeUpdate() > 0;

        } catch (Exception ex) {
            ex.printStackTrace();
            return false;
        }
    }

    // DELETE: Delete expense belonging to this user
    public boolean deleteExpense(int id, int userId) {

        String sql = "DELETE FROM expenses WHERE id=? AND user_id=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);
            ps.setInt(2, userId);

            return ps.executeUpdate() > 0;

        } catch (Exception ex) {
            ex.printStackTrace();
            return false;
        }
    }

    // Dashboard: Get total expenses
    public double getTotal(int userId) {

        String sql = "SELECT COALESCE(SUM(amount),0) FROM expenses WHERE user_id=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userId);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    return rs.getDouble(1);
                }
            }

        } catch (Exception ex) {
            ex.printStackTrace();
        }

        return 0;
    }

    // Dashboard: Get current month's expenses
    public double getMonthlyTotal(int userId) {

        String sql = "SELECT COALESCE(SUM(amount),0) FROM expenses WHERE user_id=? AND YEAR(expense_date)=YEAR(CURRENT_DATE()) AND MONTH(expense_date)=MONTH(CURRENT_DATE())";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userId);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    return rs.getDouble(1);
                }
            }

        } catch (Exception ex) {
            ex.printStackTrace();
        }

        return 0;
    }
}
