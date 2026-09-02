package vn.iotstar.controller.auth;

import java.io.IOException;
import java.time.LocalDateTime;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import vn.iotstar.entity.User;
import vn.iotstar.service.IUserService;
import vn.iotstar.service.impl.UserServiceImpl;
import vn.iotstar.util.EmailUtil;
import vn.iotstar.util.OtpUtil;

@WebServlet("/register")
public class RegisterController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final IUserService service =
            new UserServiceImpl();

    @Override
    protected void doGet(
            HttpServletRequest req,
            HttpServletResponse resp)
            throws ServletException, IOException {

        req.getRequestDispatcher(
                "/views/register.jsp"
        ).forward(req, resp);
    }

    @Override
    protected void doPost(
            HttpServletRequest req,
            HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");

        String username =
                req.getParameter("username");

        String email =
                req.getParameter("email");

        String fullname =
                req.getParameter("fullname");

        String password =
                req.getParameter("password");

        String confirmPassword =
                req.getParameter("confirmPassword");

        if (!password.equals(confirmPassword)) {

            req.setAttribute(
                    "alert",
                    "Mật khẩu xác nhận không khớp."
            );

            doGet(req, resp);
            return;
        }

        String otp = OtpUtil.generateOtp();

        User user = new User();

        user.setUserName(username.trim());
        user.setEmail(email.trim());
        user.setFullName(fullname);
        user.setPassWord(password);
        user.setRoleid(3);
        user.setActive(false);
        user.setOtp(otp);
        user.setOtpExpiry(
                LocalDateTime.now().plusMinutes(5)
        );

        if (!service.register(user)) {

            req.setAttribute(
                    "alert",
                    "Username hoặc email đã tồn tại."
            );

            doGet(req, resp);
            return;
        }

        try {

            EmailUtil.sendOtp(
                    email,
                    otp,
                    "kích hoạt tài khoản"
            );

        } catch (Exception e) {

            e.printStackTrace();

            req.setAttribute(
                    "alert",
                    "Tạo tài khoản thành công nhưng gửi email OTP thất bại: "
                            + e.getMessage()
            );

            doGet(req, resp);
            return;
        }

        HttpSession session =
                req.getSession();

        session.setAttribute(
                "verifyEmail",
                email
        );

        resp.sendRedirect(
                req.getContextPath()
                        + "/verify-otp"
        );
    }
}