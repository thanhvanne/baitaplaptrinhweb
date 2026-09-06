package vn.iotstar.controller.auth;

import java.io.IOException;
import java.time.LocalDateTime;
import java.util.Map;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import vn.iotstar.entity.User;
import vn.iotstar.service.IUserService;
import vn.iotstar.service.impl.UserServiceImpl;
import vn.iotstar.util.EmailUtil;
import vn.iotstar.util.OtpUtil;
import vn.iotstar.util.ValidationUtil;

@WebServlet("/register")
public class RegisterController
        extends HttpServlet {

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
                trim(req.getParameter("username"));

        String email =
                trim(req.getParameter("email"));

        String fullname =
                trim(req.getParameter("fullname"));

        String password =
                req.getParameter("password");

        String confirmPassword =
                req.getParameter("confirmPassword");

        User user = new User();

        user.setUserName(username);
        user.setEmail(email);
        user.setFullName(fullname);
        user.setPassWord(password);
        user.setRoleid(3);
        user.setActive(false);

        Map<String, String> errors =
                ValidationUtil.validate(user);

        if (confirmPassword == null
                || !confirmPassword.equals(password)) {

            errors.put(
                    "confirmPassword",
                    "Mật khẩu xác nhận không khớp."
            );
        }

        if (!errors.isEmpty()) {

            req.setAttribute("errors", errors);
            req.setAttribute("formUser", user);

            doGet(req, resp);
            return;
        }

        String otp =
                OtpUtil.generateOtp();

        user.setOtp(otp);

        user.setOtpExpiry(
                LocalDateTime.now()
                        .plusMinutes(5)
        );

        if (!service.register(user)) {

            req.setAttribute(
                    "alert",
                    "Username hoặc email đã tồn tại."
            );

            req.setAttribute(
                    "formUser",
                    user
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

            throw new ServletException(
                    "Tạo tài khoản thành công nhưng không gửi được OTP.",
                    e
            );
        }

        req.getSession().setAttribute(
                "verifyEmail",
                email
        );

        resp.sendRedirect(
                req.getContextPath()
                        + "/verify-otp"
        );
    }

    private String trim(String value) {

        return value == null
                ? null
                : value.trim();
    }
}