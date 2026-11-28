package helper;

import java.sql.*;
import java.util.*;
import DAO.DaoJobs;
import model.Job;

public class VerifyDatabase {
    public static void main(String[] args) {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/jobsportal", "root", "");
            Statement st = conn.createStatement();

            // Total count
            ResultSet rs = st.executeQuery("SELECT COUNT(*) FROM jobs");
            if (rs.next()) {
                System.out.println("TOTAL JOBS IN DATABASE: " + rs.getInt(1));
            }

            // Location breakdown
            System.out.println("\n--- Location Distribution (Top 8) ---");
            rs = st.executeQuery("SELECT location, COUNT(*) as cnt FROM jobs GROUP BY location ORDER BY cnt DESC LIMIT 8");
            while (rs.next()) {
                System.out.println("  " + rs.getString("location") + " -> " + rs.getInt("cnt"));
            }

            // Type breakdown
            System.out.println("\n--- Employment Type Distribution ---");
            rs = st.executeQuery("SELECT type, COUNT(*) as cnt FROM jobs GROUP BY type ORDER BY cnt DESC");
            while (rs.next()) {
                System.out.println("  " + rs.getString("type") + " -> " + rs.getInt("cnt"));
            }

            // Salary statistics
            System.out.println("\n--- Salary Highlights ---");
            rs = st.executeQuery("SELECT MIN(salary), AVG(salary), MAX(salary) FROM jobs WHERE salary > 0");
            if (rs.next()) {
                System.out.println("  Min Salary: Rs. " + rs.getDouble(1));
                System.out.println("  Avg Salary: Rs. " + Math.round(rs.getDouble(2)));
                System.out.println("  Max Salary: Rs. " + rs.getDouble(3));
            }

            // Test DaoJobs filter methods
            System.out.println("\n--- DaoJobs Location Filter Test (Kathmandu) ---");
            int ktmCount = DaoJobs.getJobCount("", "Kathmandu", 0, "");
            System.out.println("  Jobs matching 'Kathmandu': " + ktmCount);

            System.out.println("\n--- DaoJobs Location Filter Test (Lalitpur) ---");
            int lalitpurCount = DaoJobs.getJobCount("", "Lalitpur", 0, "");
            System.out.println("  Jobs matching 'Lalitpur': " + lalitpurCount);

            System.out.println("\n--- DaoJobs Search Filter Test ('Software') ---");
            int softCount = DaoJobs.getJobCount("", "", 0, "Software");
            System.out.println("  Jobs matching 'Software': " + softCount);

            System.out.println("\n--- DaoJobs Search Filter Test ('Finance') ---");
            int finCount = DaoJobs.getJobCount("", "", 0, "Finance");
            System.out.println("  Jobs matching 'Finance': " + finCount);

            System.out.println("\n--- First 5 Jobs fetched via DaoJobs.getJobs(0, 5, ...) ---");
            List<Job> topJobs = DaoJobs.getJobs(0, 5, "", "", 0, "", "Newest");
            for (Job j : topJobs) {
                System.out.println("  #" + j.getId() + " | " + j.getTitle() + " | " + j.getCompany() + " | " + j.getLocation() + " | Rs. " + j.getSalary() + " | " + j.getType());
            }

            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
