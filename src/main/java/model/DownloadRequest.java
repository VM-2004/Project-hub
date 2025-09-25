package model;

import java.sql.Timestamp;

public class DownloadRequest {
	private int id;
	private int userId;
	private int projectId;
	private String projectTitle;
	private Timestamp requestedAt;

	public DownloadRequest() {
	}

	public DownloadRequest(int id, int userId, int projectId, String projectTitle, Timestamp requestedAt) {
		this.id = id;
		this.userId = userId;
		this.projectId = projectId;
		this.projectTitle = projectTitle;
		this.requestedAt = requestedAt;
	}

	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public int getUserId() {
		return userId;
	}

	public void setUserId(int userId) {
		this.userId = userId;
	}

	public int getProjectId() {
		return projectId;
	}

	public void setProjectId(int projectId) {
		this.projectId = projectId;
	}

	public String getProjectTitle() {
		return projectTitle;
	}

	public void setProjectTitle(String projectTitle) {
		this.projectTitle = projectTitle;
	}

	public Timestamp getRequestedAt() {
		return requestedAt;
	}

	public void setRequestedAt(Timestamp requestedAt) {
		this.requestedAt = requestedAt;
	}
}