package admin;

import java.io.File;
import java.io.IOException;
import java.sql.*;
import java.util.Properties;

import javax.mail.*;
import javax.mail.internet.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import utils.DBConnection;

@WebServlet("/SendEmailServlet")
public class SendEmailServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession();
		String email = (String) session.getAttribute("email");
		Integer projectId = (Integer) session.getAttribute("projectId");
		Integer requestId = (Integer) session.getAttribute("requestId");

		if (email != null && projectId != null && requestId != null) {
			String subject = "Project Download Approval - Project ID: " + projectId;
			String baseMessage = "Dear User,\n\nYour request (ID: " + requestId
					+ ") to download the project has been approved.\n\n";

			try {
				// ✅ Brevo SMTP config
				Properties props = new Properties();
				props.put("mail.smtp.auth", "true");
				props.put("mail.smtp.starttls.enable", "true");
				props.put("mail.smtp.host", "smtp-relay.brevo.com");
				props.put("mail.smtp.port", "587");
				props.put("mail.smtp.ssl.trust", "smtp-relay.brevo.com");

				Session mailSession = Session.getInstance(props, new javax.mail.Authenticator() {
					protected PasswordAuthentication getPasswordAuthentication() {
						return new PasswordAuthentication("936687001@smtp-brevo.com", "GEOC6YyXIk97srHJ");
					}
				});
				mailSession.setDebug(true);

				// ✅ Fetch zip_file_path from DB
				String zipFilePath = null;
				try (Connection conn = DBConnection.getConnection()) {
					String sql = "SELECT zip_file_path FROM projects WHERE id = ?";
					try (PreparedStatement ps = conn.prepareStatement(sql)) {
						ps.setInt(1, projectId);
						try (ResultSet rs = ps.executeQuery()) {
							if (rs.next()) {
								zipFilePath = rs.getString("zip_file_path");
							}
						}
					}
				} catch (Exception e) {
					e.printStackTrace();
				}

				// ✅ Create mail content
				MimeMessage mimeMessage = new MimeMessage(mailSession);
				mimeMessage.setFrom(new InternetAddress("varshapramodmahajan2004@gmail.com")); // verified sender
				mimeMessage.setRecipients(Message.RecipientType.TO, InternetAddress.parse(email));
				mimeMessage.setSubject(subject);

				MimeMultipart multipart = new MimeMultipart();
				MimeBodyPart messagePart = new MimeBodyPart();

				String finalMessage = baseMessage
						+ "Please find the attached project file.\n\nBest regards,\nProjectHub Admin";

				boolean fileAttached = false;
				if (zipFilePath != null) {
					String fullFilePath = getServletContext().getRealPath("/" + zipFilePath);
					System.out.println("Looking for file: " + fullFilePath);

					File file = new File(fullFilePath);
					if (file.exists() && file.isFile()) {
						long fileSizeMB = file.length() / (1024 * 1024);
						if (fileSizeMB <= 25) {
							MimeBodyPart attachmentPart = new MimeBodyPart();
							attachmentPart.attachFile(file);
							multipart.addBodyPart(attachmentPart);
							fileAttached = true;
							System.out.println("File attached successfully (" + fileSizeMB + " MB).");
						} else {
							finalMessage += "\n\nNote: File too large (" + fileSizeMB
									+ " MB). Download manually from:\n" + request.getScheme() + "://"
									+ request.getServerName() + ":" + request.getServerPort() + request.getContextPath()
									+ "/" + zipFilePath;
							System.out.println("File too large, added download link.");
						}
					} else {
						finalMessage += "\n\nNote: File not found to attach.";
						System.out.println("File not found: " + fullFilePath);
					}
				} else {
					finalMessage += "\n\nNote: No file path found for project.";
					System.out.println("No zip_file_path found in DB.");
				}

				messagePart.setText(finalMessage);
				multipart.addBodyPart(messagePart);
				mimeMessage.setContent(multipart);

				// ✅ Send
				Transport.send(mimeMessage);
				session.setAttribute("successMessage", "✅ Email sent successfully to " + email);
				System.out.println("Email sent successfully.");

			} catch (MessagingException e) {
				session.setAttribute("successMessage", "❌ Failed to send email: " + e.getMessage());
				e.printStackTrace();
			}

			// cleanup
			session.removeAttribute("email");
			session.removeAttribute("projectId");
			session.removeAttribute("requestId");

			response.sendRedirect(request.getContextPath() + "/Admin/project_requests.jsp");

		} else {
			response.sendRedirect(request.getContextPath() + "/Admin/project_requests.jsp?error=invalidSession");
		}
	}
}
