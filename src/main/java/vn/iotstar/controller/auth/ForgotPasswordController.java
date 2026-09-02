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

@WebServlet("/forgot-password")
public class ForgotPasswordController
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
                "/views/forgot-password.jsp"
        ).forward(req, resp);
    }

    @Override
    protected void doPost(
            HttpServletRequest req,
            HttpServletResponse resp)
            throws ServletException, IOException {

        String email =
                req.getParameter("email");

        User user =
                service.findByEmail(email);

        if (user == null) {

            req.setAttribute(
                    "alert",
                    "Không tìm thấy email."
            );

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

        service.update(user);

        try {

            EmailUtil.sendOtp(
                    email,
                    otp,
                    "đặt lại mật khẩu"
            );

        } catch (Exception e) {

            throw new ServletException(
                    "Không gửi được OTP",
                    e
            );
        }

        req.getSession().setAttribute(
                "resetEmail",
                email
        );

        resp.sendRedirect(
                req.getContextPath()
                        + "/reset-password"
        );
    }
}