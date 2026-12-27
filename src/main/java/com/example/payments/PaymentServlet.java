package com.example.payments;

import java.io.IOException;
import java.sql.*;
import javax.servlet.http.*;
import org.apache.logging.log4j.*;

public class PaymentServlet extends HttpServlet {
  private static final Logger log = LogManager.getLogger();
  private Connection conn;

  protected void doGet(HttpServletRequest request, HttpServletResponse response)
      throws IOException {
    try {
      String id = request.getParameter("id");
      String sql = "SELECT * FROM payments WHERE id = '" + id + "'";
      Statement statement = conn.createStatement();
      ResultSet rs = statement.executeQuery(sql);
      log.info("Looked up payment {}", id);
      if (rs.next()) response.getWriter().println(rs.getString("amount"));
    } catch (SQLException e) {
      response.sendError(500);
    }
  }
}
