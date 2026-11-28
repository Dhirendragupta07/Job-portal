package DAO;

import dbHelper.MyConnect;
import model.Inquiry;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class DaoInquiry {

    private static volatile boolean tableVerified = false;

    public static synchronized void ensureTableExists() {
        if (tableVerified) {
            return;
        }
        String sql = "CREATE TABLE IF NOT EXISTS inquiries (" +
                     "id INT AUTO_INCREMENT PRIMARY KEY, " +
                     "name VARCHAR(150) NOT NULL, " +
                     "email VARCHAR(150) NOT NULL, " +
                     "phone VARCHAR(50) DEFAULT NULL, " +
                     "contact_method VARCHAR(50) DEFAULT 'email', " +
                     "message TEXT NOT NULL, " +
                     "status VARCHAR(20) DEFAULT 'New', " +
                     "created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP" +
                     ") ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;";
        try (Connection conn = MyConnect.connectDatab()) {
            if (conn != null) {
                try (Statement stmt = conn.createStatement()) {
                    stmt.executeUpdate(sql);
                    tableVerified = true;
                }
            }
        } catch (Exception e) {
            System.err.println("Error ensuring inquiries table: " + e.getMessage());
        }
    }

    public static int addInquiry(Inquiry inq) {
        ensureTableExists();
        int result = 0;
        String sql = "INSERT INTO inquiries (name, email, phone, contact_method, message, status) VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection conn = MyConnect.connectDatab()) {
            if (conn != null) {
                try (PreparedStatement ps = conn.prepareStatement(sql)) {
                    ps.setString(1, inq.getName());
                    ps.setString(2, inq.getEmail());
                    ps.setString(3, inq.getPhone() != null ? inq.getPhone() : "");
                    ps.setString(4, inq.getContactMethod() != null ? inq.getContactMethod() : "email");
                    ps.setString(5, inq.getMessage());
                    ps.setString(6, inq.getStatus() != null ? inq.getStatus() : "New");
                    result = ps.executeUpdate();
                }
            }
        } catch (Exception e) {
            System.err.println("Error saving inquiry: " + e.getMessage());
        }
        return result;
    }

    public static List<Inquiry> getAllInquiries() {
        ensureTableExists();
        List<Inquiry> list = new ArrayList<>();
        String sql = "SELECT * FROM inquiries ORDER BY id DESC";
        try (Connection conn = MyConnect.connectDatab()) {
            if (conn != null) {
                try (Statement stmt = conn.createStatement();
                     ResultSet rs = stmt.executeQuery(sql)) {
                    while (rs.next()) {
                        Inquiry inq = new Inquiry();
                        inq.setId(rs.getInt("id"));
                        inq.setName(rs.getString("name"));
                        inq.setEmail(rs.getString("email"));
                        inq.setPhone(rs.getString("phone"));
                        inq.setContactMethod(rs.getString("contact_method"));
                        inq.setMessage(rs.getString("message"));
                        inq.setStatus(rs.getString("status"));
                        Timestamp ts = rs.getTimestamp("created_at");
                        inq.setCreatedAt(ts != null ? ts.toString() : "");
                        list.add(inq);
                    }
                }
            }
        } catch (Exception e) {
            System.err.println("Error retrieving inquiries: " + e.getMessage());
        }
        return list;
    }

    public static Inquiry getInquiryById(int id) {
        ensureTableExists();
        Inquiry inq = null;
        String sql = "SELECT * FROM inquiries WHERE id = ?";
        try (Connection conn = MyConnect.connectDatab()) {
            if (conn != null) {
                try (PreparedStatement ps = conn.prepareStatement(sql)) {
                    ps.setInt(1, id);
                    try (ResultSet rs = ps.executeQuery()) {
                        if (rs.next()) {
                            inq = new Inquiry();
                            inq.setId(rs.getInt("id"));
                            inq.setName(rs.getString("name"));
                            inq.setEmail(rs.getString("email"));
                            inq.setPhone(rs.getString("phone"));
                            inq.setContactMethod(rs.getString("contact_method"));
                            inq.setMessage(rs.getString("message"));
                            inq.setStatus(rs.getString("status"));
                            Timestamp ts = rs.getTimestamp("created_at");
                            inq.setCreatedAt(ts != null ? ts.toString() : "");
                        }
                    }
                }
            }
        } catch (Exception e) {
            System.err.println("Error retrieving inquiry by id: " + e.getMessage());
        }
        return inq;
    }

    public static int getTotalInquiriesCount() {
        ensureTableExists();
        int count = 0;
        String sql = "SELECT COUNT(*) FROM inquiries";
        try (Connection conn = MyConnect.connectDatab()) {
            if (conn != null) {
                try (Statement stmt = conn.createStatement();
                     ResultSet rs = stmt.executeQuery(sql)) {
                    if (rs.next()) {
                        count = rs.getInt(1);
                    }
                }
            }
        } catch (Exception e) {
            System.err.println("Error counting inquiries: " + e.getMessage());
        }
        return count;
    }

    public static int getNewInquiriesCount() {
        ensureTableExists();
        int count = 0;
        String sql = "SELECT COUNT(*) FROM inquiries WHERE status = 'New'";
        try (Connection conn = MyConnect.connectDatab()) {
            if (conn != null) {
                try (Statement stmt = conn.createStatement();
                     ResultSet rs = stmt.executeQuery(sql)) {
                    if (rs.next()) {
                        count = rs.getInt(1);
                    }
                }
            }
        } catch (Exception e) {
            System.err.println("Error counting new inquiries: " + e.getMessage());
        }
        return count;
    }

    public static boolean updateStatus(int id, String newStatus) {
        ensureTableExists();
        String sql = "UPDATE inquiries SET status = ? WHERE id = ?";
        try (Connection conn = MyConnect.connectDatab()) {
            if (conn != null) {
                try (PreparedStatement ps = conn.prepareStatement(sql)) {
                    ps.setString(1, newStatus);
                    ps.setInt(2, id);
                    return ps.executeUpdate() > 0;
                }
            }
        } catch (Exception e) {
            System.err.println("Error updating inquiry status: " + e.getMessage());
        }
        return false;
    }

    public static boolean deleteInquiry(int id) {
        ensureTableExists();
        String sql = "DELETE FROM inquiries WHERE id = ?";
        try (Connection conn = MyConnect.connectDatab()) {
            if (conn != null) {
                try (PreparedStatement ps = conn.prepareStatement(sql)) {
                    ps.setInt(1, id);
                    return ps.executeUpdate() > 0;
                }
            }
        } catch (Exception e) {
            System.err.println("Error deleting inquiry: " + e.getMessage());
        }
        return false;
    }
}
