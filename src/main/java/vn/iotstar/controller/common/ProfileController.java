package vn.iotstar.controller.common;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.UUID;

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
        fileSizeThreshold = 1024 * 1024,
        maxFileSize = 1024 * 1024 * 5,
        maxRequestSize = 1024 * 1024 * 10
)
public class ProfileController
        extends HttpServlet {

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

        if (session == null) {
            redirectLogin(req, resp);
            return;
        }

        User account =
                (User) session.getAttribute(
                        Constant.SESSION_ACCOUNT
                );

        if (account == null) {
            redirectLogin(req, resp);
            return;
        }

        User user =
                userService.findByUsername(
                        account.getUserName()
                );

        if (user == null) {

            session.invalidate();

            redirectLogin(req, resp);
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

        if (session == null) {
            redirectLogin(req, resp);
            return;
        }

        User account =
                (User) session.getAttribute(
                        Constant.SESSION_ACCOUNT
                );

        if (account == null) {
            redirectLogin(req, resp);
            return;
        }

        User user =
                userService.findByUsername(
                        account.getUserName()
                );

        if (user == null) {

            session.invalidate();

            redirectLogin(req, resp);
            return;
        }

        String action =
                req.getParameter("action");

        if ("changePassword".equals(action)) {

            changePassword(
                    req,
                    resp,
                    session,
                    user
            );

            return;
        }

        if ("deleteAvatar".equals(action)) {

            deleteAvatar(
                    req,
                    resp,
                    session,
                    user
            );

            return;
        }

        updateProfile(
                req,
                resp,
                session,
                user
        );
    }

    private void updateProfile(
            HttpServletRequest req,
            HttpServletResponse resp,
            HttpSession session,
            User user)
            throws ServletException, IOException {

        String fullname =
                trim(req.getParameter("fullname"));

        String phone =
                trim(req.getParameter("phone"));

        if (fullname != null
                && fullname.length() > 255) {

            showError(
                    req,
                    resp,
                    user,
                    "Họ và tên không được vượt quá 255 ký tự."
            );

            return;
        }

        if (phone != null
                && !phone.isBlank()
                && !phone.matches(
                        "^[0-9+\\- ]{9,20}$"
                )) {

            showError(
                    req,
                    resp,
                    user,
                    "Số điện thoại không hợp lệ."
            );

            return;
        }

        user.setFullName(fullname);
        user.setPhone(phone);

        String oldAvatar =
                user.getAvatar();

        String newAvatar = null;

        Part imagePart =
                req.getPart("images");

        if (imagePart != null
                && imagePart.getSize() > 0) {

            String contentType =
                    imagePart.getContentType();

            if (contentType == null
                    || !contentType.startsWith(
                            "image/"
                    )) {

                showError(
                        req,
                        resp,
                        user,
                        "File được chọn không phải hình ảnh."
                );

                return;
            }

            newAvatar =
                    saveImage(imagePart);

            user.setAvatar(newAvatar);
        }

        try {

            userService.update(user);

        } catch (RuntimeException e) {

            if (newAvatar != null) {

                try {
                    deleteImage(newAvatar);
                } catch (IOException ignored) {
                }
            }

            throw new ServletException(
                    "Không thể cập nhật hồ sơ.",
                    e
            );
        }

        if (newAvatar != null) {

            try {
                deleteImage(oldAvatar);
            } catch (IOException e) {
                e.printStackTrace();
            }
        }

        session.setAttribute(
                Constant.SESSION_ACCOUNT,
                user
        );

        resp.sendRedirect(
                req.getContextPath()
                        + "/profile?success=1"
        );
    }

    private void deleteAvatar(
            HttpServletRequest req,
            HttpServletResponse resp,
            HttpSession session,
            User user)
            throws ServletException, IOException {

        String oldAvatar =
                user.getAvatar();

        if (oldAvatar == null
                || oldAvatar.isBlank()) {

            resp.sendRedirect(
                    req.getContextPath()
                            + "/profile"
            );

            return;
        }

        user.setAvatar(null);

        try {

            userService.update(user);

        } catch (RuntimeException e) {

            user.setAvatar(oldAvatar);

            throw new ServletException(
                    "Không thể xóa ảnh đại diện.",
                    e
            );
        }

        try {

            deleteImage(oldAvatar);

        } catch (IOException e) {

            e.printStackTrace();
        }

        session.setAttribute(
                Constant.SESSION_ACCOUNT,
                user
        );

        resp.sendRedirect(
                req.getContextPath()
                        + "/profile?avatarDeleted=1"
        );
    }

    private void changePassword(
            HttpServletRequest req,
            HttpServletResponse resp,
            HttpSession session,
            User user)
            throws ServletException, IOException {

        String currentPassword =
                req.getParameter(
                        "currentPassword"
                );

        String newPassword =
                req.getParameter(
                        "newPassword"
                );

        String confirmPassword =
                req.getParameter(
                        "confirmNewPassword"
                );

        if (currentPassword == null
                || currentPassword.isBlank()) {

            showPasswordError(
                    req,
                    resp,
                    user,
                    "Vui lòng nhập mật khẩu hiện tại."
            );

            return;
        }

        if (!currentPassword.equals(
                user.getPassWord()
        )) {

            showPasswordError(
                    req,
                    resp,
                    user,
                    "Mật khẩu hiện tại không đúng."
            );

            return;
        }

        if (newPassword == null
                || newPassword.isBlank()) {

            showPasswordError(
                    req,
                    resp,
                    user,
                    "Vui lòng nhập mật khẩu mới."
            );

            return;
        }

        if (newPassword.length() < 6) {

            showPasswordError(
                    req,
                    resp,
                    user,
                    "Mật khẩu mới phải có ít nhất 6 ký tự."
            );

            return;
        }

        if (newPassword.length() > 255) {

            showPasswordError(
                    req,
                    resp,
                    user,
                    "Mật khẩu mới không được vượt quá 255 ký tự."
            );

            return;
        }

        if (confirmPassword == null
                || !newPassword.equals(
                        confirmPassword
                )) {

            showPasswordError(
                    req,
                    resp,
                    user,
                    "Xác nhận mật khẩu mới không khớp."
            );

            return;
        }

        if (newPassword.equals(
                currentPassword
        )) {

            showPasswordError(
                    req,
                    resp,
                    user,
                    "Mật khẩu mới phải khác mật khẩu hiện tại."
            );

            return;
        }

        user.setPassWord(
                newPassword
        );

        try {

            userService.update(user);

        } catch (RuntimeException e) {

            throw new ServletException(
                    "Không thể đổi mật khẩu.",
                    e
            );
        }

        session.setAttribute(
                Constant.SESSION_ACCOUNT,
                user
        );

        resp.sendRedirect(
                req.getContextPath()
                        + "/profile?passwordChanged=1"
        );
    }

    private String saveImage(
            Part part)
            throws IOException {

        String submittedName =
                part.getSubmittedFileName();

        if (submittedName == null
                || submittedName.isBlank()) {

            throw new IOException(
                    "Tên file không hợp lệ."
            );
        }

        String originalName =
                Paths.get(submittedName)
                        .getFileName()
                        .toString();

        String extension =
                getExtension(originalName);

        String fileName =
                UUID.randomUUID()
                        .toString()
                        .replace("-", "")
                        + extension;

        File uploadDirectory =
                new File(
                        Constant.UPLOAD_DIR,
                        "user"
                );

        if (!uploadDirectory.exists()
                && !uploadDirectory.mkdirs()) {

            throw new IOException(
                    "Không thể tạo thư mục upload: "
                            + uploadDirectory
                                    .getAbsolutePath()
            );
        }

        File output =
                new File(
                        uploadDirectory,
                        fileName
                );

        part.write(
                output.getAbsolutePath()
        );

        return "user/" + fileName;
    }

    private String getExtension(
            String fileName) {

        int dot =
                fileName.lastIndexOf('.');

        if (dot < 0) {
            return "";
        }

        return fileName
                .substring(dot)
                .toLowerCase();
    }

    private void deleteImage(
            String image)
            throws IOException {

        if (image == null
                || image.isBlank()) {

            return;
        }

        if (image.startsWith("http://")
                || image.startsWith("https://")) {

            return;
        }

        File root =
                new File(
                        Constant.UPLOAD_DIR
                ).getCanonicalFile();

        File imageFile =
                new File(
                        root,
                        image
                ).getCanonicalFile();

        if (!imageFile.toPath()
                .startsWith(root.toPath())) {

            return;
        }

        Files.deleteIfExists(
                imageFile.toPath()
        );
    }

    private void showError(
            HttpServletRequest req,
            HttpServletResponse resp,
            User user,
            String message)
            throws ServletException, IOException {

        req.setAttribute(
                "alert",
                message
        );

        req.setAttribute(
                "user",
                user
        );

        req.getRequestDispatcher(
                "/views/profile.jsp"
        ).forward(req, resp);
    }

    private void showPasswordError(
            HttpServletRequest req,
            HttpServletResponse resp,
            User user,
            String message)
            throws ServletException, IOException {

        req.setAttribute(
                "passwordAlert",
                message
        );

        req.setAttribute(
                "user",
                user
        );

        req.getRequestDispatcher(
                "/views/profile.jsp"
        ).forward(req, resp);
    }

    private String trim(
            String value) {

        if (value == null) {
            return null;
        }

        return value.trim();
    }

    private void redirectLogin(
            HttpServletRequest req,
            HttpServletResponse resp)
            throws IOException {

        resp.sendRedirect(
                req.getContextPath()
                        + "/login"
        );
    }
}