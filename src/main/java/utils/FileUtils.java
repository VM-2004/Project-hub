package utils;

import java.io.*;
import java.nio.file.*;

public class FileUtils {
    public static boolean deleteFile(String path) {
        try {
            return Files.deleteIfExists(Paths.get(path));
        } catch (IOException e) {
            e.printStackTrace();
            return false;
        }
    }

    public static String readFileAsString(String path) {
        try {
            return new String(Files.readAllBytes(Paths.get(path)));
        } catch (IOException e) {
            e.printStackTrace();
            return null;
        }
    }

    public static boolean writeFile(String path, String content) {
        try {
            Files.write(Paths.get(path), content.getBytes());
            return true;
        } catch (IOException e) {
            e.printStackTrace();
            return false;
        }
    }

    // ✅ Add this method
    public static String getLogFilePath() {
        // Example: assume logs.txt is stored in project folder /logs/logs.txt
        // Change the path as needed
        return "C:/logs/logs.txt";  // absolute path
        // or relative: return "logs/logs.txt";
    }
}
