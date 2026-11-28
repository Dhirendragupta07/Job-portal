package helper;

import java.io.*;
import java.nio.charset.StandardCharsets;
import java.sql.*;
import dbHelper.MyConnect;

public class MerojobDataLoader {

    public static void main(String[] args) {
        // Resolve data file relative to workspace
        File file = new File("jobs_data.txt");
        if (!file.exists()) {
            file = new File("web/WEB-INF/jobs_data.txt");
        }
        if (!file.exists()) {
            file = new File("C:\\Users\\Dhirendri Kumar\\Desktop\\JobsPortalAssignment\\JobsPortalAssignment\\jobs_data.txt");
        }

        if (!file.exists()) {
            System.err.println("Could not locate jobs_data.txt file!");
            return;
        }

        System.out.println("Loading jobs from: " + file.getAbsolutePath());

        try (Connection conn = MyConnect.connectDatab()) {
            if (conn == null) {
                System.err.println("Could not connect to database!");
                return;
            }

            String checkSql = "SELECT id FROM jobs WHERE title = ? AND company = ?";
            String insertSql = "INSERT INTO jobs (title, company, location, salary, description, type) VALUES (?, ?, ?, ?, ?, ?)";

            try (PreparedStatement checkPs = conn.prepareStatement(checkSql);
                 PreparedStatement insertPs = conn.prepareStatement(insertSql);
                 BufferedReader reader = new BufferedReader(new InputStreamReader(new FileInputStream(file), StandardCharsets.UTF_8))) {

                int totalRead = 0;
                int inserted = 0;
                int skipped = 0;

                String line;
                while ((line = reader.readLine()) != null) {
                    String title = line.trim();
                    String company = reader.readLine().trim();
                    String location = reader.readLine().trim();
                    double salary = Double.parseDouble(reader.readLine().trim());
                    String type = reader.readLine().trim();
                    String description = reader.readLine().trim();
                    String delim = reader.readLine(); // ===JOB_END===

                    totalRead++;

                    // Check if job already exists to prevent duplicate entries
                    checkPs.setString(1, title);
                    checkPs.setString(2, company);
                    try (ResultSet rs = checkPs.executeQuery()) {
                        if (rs.next()) {
                            skipped++;
                        } else {
                            insertPs.setString(1, title);
                            insertPs.setString(2, company);
                            insertPs.setString(3, location);
                            insertPs.setDouble(4, salary);
                            insertPs.setString(5, description);
                            insertPs.setString(6, type);
                            insertPs.addBatch();
                            inserted++;
                        }
                    }
                }

                if (inserted > 0) {
                    insertPs.executeBatch();
                }

                System.out.println("--- Import Summary ---");
                System.out.println("Total records processed: " + totalRead);
                System.out.println("New records inserted: " + inserted);
                System.out.println("Existing records preserved: " + skipped);

                try (Statement st = conn.createStatement();
                     ResultSet countRs = st.executeQuery("SELECT COUNT(*) FROM jobs")) {
                    if (countRs.next()) {
                        System.out.println("Total jobs in database NOW: " + countRs.getInt(1));
                    }
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
