package helper;

import java.io.*;

public class AdminFileHelper {
    private final String filePath;

    public AdminFileHelper(String filePath) {
        this.filePath = filePath;
    }

    public boolean userExists(String userID) throws IOException {
        File file = new File(filePath);
        if (!file.exists()) return false;

        try (BufferedReader reader = new BufferedReader(new FileReader(file))) {
            String line;
            while ((line = reader.readLine()) != null) {
                String[] parts = line.split(",");
                if (parts.length >= 1 && parts[0].equals(userID)) {
                    return true;
                }
            }
        }
        return false;
    }

    public void addUser(String userID, String password) throws IOException {
        File file = new File(filePath);
        file.getParentFile().mkdirs();
        try (BufferedWriter writer = new BufferedWriter(new FileWriter(file, true))) {
            writer.write(userID + "," + password);
            writer.newLine();
        }
    }
}