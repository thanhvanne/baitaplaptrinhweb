package vn.iotstar.controller.common;

import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.nio.file.Files;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import vn.iotstar.util.Constant;

@WebServlet(urlPatterns = "/image")
public class DownloadImageController
        extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(
            HttpServletRequest req,
            HttpServletResponse resp)
            throws ServletException, IOException {

        String fname =
                req.getParameter("fname");

        if (fname == null
                || fname.isBlank()) {

            resp.sendError(400);
            return;
        }

        File root =
                new File(
                        Constant.UPLOAD_DIR
                ).getCanonicalFile();

        File file =
                new File(
                        root,
                        fname
                ).getCanonicalFile();

        if (!file.toPath()
                .startsWith(root.toPath())) {

            resp.sendError(403);
            return;
        }

        if (!file.exists()
                || !file.isFile()) {

            resp.sendError(404);
            return;
        }

        String contentType =
                Files.probeContentType(
                        file.toPath()
                );

        if (contentType == null) {
            contentType =
                    "application/octet-stream";
        }

        resp.setContentType(contentType);

        try (
                InputStream in =
                        new FileInputStream(file);

                OutputStream out =
                        resp.getOutputStream()
        ) {

            in.transferTo(out);
        }
    }
}