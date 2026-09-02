package vn.iotstar.controller.auth;

import java.io.IOException;
import java.time.LocalDateTime;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import vn.iotstar.entity.User;
import vn.iotstar.service.IUserService;
import vn.iotstar.service.impl.UserServiceImpl;

@WebServlet("/reset-password")
public class ResetPasswordController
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
                "/views/reset-password.jsp"
        ).forward(req, resp);
    }

    @Override
    protected void doPost(
            HttpServletRequest req,
            HttpServletResponse resp)
            throws ServletException, IOException {

        String email =
                (String) req.getSession()
                        .getAttribute("resetEmail");

        String otp =
                req.getParameter("otp");

        String password =
                req.getParameter("password");

        String confirm =
                req.getParameter(
                        "confirmPassword"
                );

        if (!password.equals(confirm)) {

            req.setAttribute(
                    "alert",
                    "Mật khẩu xác nhận không khớp."
            );

            doGet(req, resp);
            return;
        }

        User user =
                service.findByEmail(email);

        if (user == null
                || user.getOtp() == null
                || !user.getOtp().equals(otp)
                || user.getOtpExpiry() == null
                || user.getOtpExpiry()
                .isBefore(LocalDateTime.now())) {

            req.setAttribute(
                    "alert",
                    "OTP không đúng hoặc đã hết hạn."
            );

            doGet(req, resp);
            return;
        }

        user.setPassWord(password);
        user.setOtp(null);
        user.setOtpExpiry(null);

        service.update(user);

        req.getSession()
                .removeAttribute("resetEmail");

        resp.sendRedirect(
                req.getContextPath()
                        + "/login"
        );
    }
}