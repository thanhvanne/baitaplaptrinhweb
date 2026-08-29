package vn.iotstar.connection;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

    private final String url =
            "jdbc:sqlserver://localhost:1433;databaseName=ServletAssignmentDB;encrypt=true;trustServerCertificate=true";

    private final String user = "sa";
    private final String pass = "123456";

    public Connection getConnection() throws Exception {
        Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
        return DriverManager.getConnection(url, user, pass);
    }
}