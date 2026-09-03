package vn.iotstar.controller.common;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;

import vn.iotstar.entity.User;
import vn.iotstar.service.IUserService;
import vn.iotstar.service.impl.UserServiceImpl;
import vn.iotstar.util.Constant;

@WebServlet("/profile")
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024 * 2,
        maxFileSize = 1024 * 1024 * 5,
        maxRequestSize = 1024 * 1024 * 10
)
public class ProfileController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final IUserService userService =
            new UserServiceImpl();

    @Override
    protected void doGet(
            HttpServletRequest req,
            HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session =
                req.getSession(false);

        if (session == null
                || session.getAttribute(
                        Constant.SESSION_ACCOUNT
                ) == null) {

            resp.sendRedirect(
                    req.getContextPath()
                    + "/login"
            );

            return;
        }

        User account =
                (User) session.getAttribute(
                        Constant.SESSION_ACCOUNT
                );

        /*
         * Load lại từ DB để profile luôn
         * sử dụng dữ liệu mới nhất.
         */
        User user =
                userService.findByUsername(
                        account.getUserName()
                );

        if (user == null) {

            session.invalidate();

            resp.sendRedirect(
                    req.getContextPath()
                    + "/login"
            );

            return;
        }

        session.setAttribute(
                Constant.SESSION_ACCOUNT,
                user
        );

        req.setAttribute(
                "user",
                user
        );

        req.getRequestDispatcher(
                "/views/profile.jsp"
        ).forward(req, resp);
    }

    @Override
    protected void doPost(
            HttpServletRequest req,
            HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");

        HttpSession session =
                req.getSession(false);

        if (session == null
                || session.getAttribute(
                        Constant.SESSION_ACCOUNT
                ) == null) {

            resp.sendRedirect(
                    req.getContextPath()
                    + "/login"
            );

            return;
        }

        User account =
                (User) session.getAttribute(
                        Constant.SESSION_ACCOUNT
                );

        User user =
                userService.findByUsername(
                        account.getUserName()
                );

        if (user == null) {

            resp.sendRedirect(
                    req.getContextPath()
                    + "/login"
            );

            return;
        }

        String fullname =
                req.getParameter("fullname");

        String phone =
                req.getParameter("phone");

        user.setFullName(
                fullname == null
                        ? null
                        : fullname.trim()
        );

        user.setPhone(
                phone == null
                        ? null
                        : phone.trim()
        );

        Part imagePart =
                req.getPart("images");

        if (imagePart != null
                && imagePart.getSize() > 0) {

            /*
             * Chỉ nhận file image.
             */
            String contentType =
                    imagePart.getContentType();

            if (contentType == null
                    || !contentType.startsWith(
                            "image/"
                    )) {

                req.setAttribute(
                        "alert",
                        "File được chọn không phải hình ảnh."
                );

                req.setAttribute(
                        "user",
                        user
                );

                req.getRequestDispatcher(
                        "/views/profile.jsp"
                ).forward(req, resp);

                return;
            }

            String oldAvatar =
                    user.getAvatar();

            String image =
                    saveImage(imagePart);

            user.setAvatar(image);

            /*
             * Chỉ xóa ảnh cũ sau khi
             * ảnh mới được lưu thành công.
             */
            deleteOldImage(oldAvatar);
        }

        userService.update(user);

        /*
         * Cập nhật session ngay để header
         * SiteMesh hiện fullname/avatar mới.
         */
        session.setAttribute(
                Constant.SESSION_ACCOUNT,
                user
        );

        resp.sendRedirect(
                req.getContextPath()
                + "/profile?success=1"
        );
    }

    private String saveImage(Part part)
            throws IOException {

        String original =
                Paths.get(
                        part.getSubmittedFileName()
                ).getFileName().toString();

        String extension = "";

        int dot =
                original.lastIndexOf('.');

        if (dot >= 0) {
            extension =
                    original.substring(dot);
        }

        String fileName =
                System.currentTimeMillis()
                + extension;

        File directory =
                new File(
                        Constant.UPLOAD_DIR,
                        "user"
                );

        if (!directory.exists()
                && !directory.mkdirs()) {

            throw new IOException(
                    "Không tạo được thư mục upload."
            );
        }

        File output =
                new File(
                        directory,
                        fileName
                );

        part.write(
                output.getAbsolutePath()
        );

        return "user/" + fileName;
    }

    private void deleteOldImage(
            String oldAvatar)
            throws IOException {

        if (oldAvatar == null
                || oldAvatar.isBlank()
                || oldAvatar.startsWith("http://")
                || oldAvatar.startsWith("https://")) {

            return;
        }

        Path oldFile =
                Paths.get(
                        Constant.UPLOAD_DIR,
                        oldAvatar
                );

        Files.deleteIfExists(oldFile);
    }
}