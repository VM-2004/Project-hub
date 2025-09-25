package model;

import java.sql.Date;

public class Project {
    private int id;
    private String title;
    private String category;
    private Date dateAdded;
    private String description;
    private String fileName;

    // No-argument constructor (recommended for frameworks, JSP, etc.)
    public Project() {
    }

    // All-args constructor
    public Project(int id, String title, String category, Date dateAdded, String description, String fileName) {
        this.id = id;
        this.title = title;
        this.category = category;
        this.dateAdded = dateAdded;
        this.description = description;
        this.fileName = fileName;
    }

    // Partial constructor you already had
    public Project(int id, String title, String category, Date dateAdded) {
        this.id = id;
        this.title = title;
        this.category = category;
        this.dateAdded = dateAdded;
    }

    // Getters and Setters
    public int getId() {
        return id;
    }

    public void setId(int id) {  // new setter
        this.id = id;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {  // new setter
        this.title = title;
    }

    public String getCategory() {
        return category;
    }

    public void setCategory(String category) {  // new setter
        this.category = category;
    }

    public Date getDateAdded() {
        return dateAdded;
    }

    public void setDateAdded(Date dateAdded) {  // new setter
        this.dateAdded = dateAdded;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getFileName() {
        return fileName;
    }

    public void setFileName(String fileName) {
        this.fileName = fileName;
    }
}
