package admin;

import java.io.*;
import javax.servlet.*;
import javax.servlet.annotation.*;
import javax.servlet.http.*;
import utils.FileUtils;

@WebServlet("/Admin/DownloadLogsServlet")
public class DownloadLogsServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
        String logPath = FileUtils.getLogFilePath();
        File file = new File(logPath);

        response.setContentType("text/plain");
        response.setHeader("Content-Disposition", "attachment; filename=\"logs.txt\"");

        try (FileInputStream in = new FileInputStream(file);
             OutputStream out = response.getOutputStream()) {
            byte[] buffer = new byte[4096];
            int count;
            while ((count = in.read(buffer)) > 0) {
                out.write(buffer, 0, count);
            }
        }
    }
}
