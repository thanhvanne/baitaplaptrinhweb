package vn.iotstar.controller.auth;

import java.io.IOException;
import java.time.LocalDateTime;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import vn.iotstar.entity.User;
import vn.iotstar.service.IUserService;
import vn.iotstar.service.impl.UserServiceImpl;

@WebServlet("/verify-otp")
public class VerifyOtpController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final IUserService service =
            new UserServiceImpl();

    @Override
    protected void doGet(
            HttpServletRequest req,
            HttpServletResponse resp)
            throws ServletException, IOException {

        req.getRequestDispatcher(
                "/views/verify-otp.jsp"
        ).forward(req, resp);
    }

    @Override
    protected void doPost(
            HttpServletRequest req,
            HttpServletResponse resp)
            throws ServletException, IOException {

        String email =
                (String) req.getSession()
                        .getAttribute("verifyEmail");

        String otp =
                req.getParameter("otp");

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

        user.setActive(true);
        user.setOtp(null);
        user.setOtpExpiry(null);

        service.update(user);

        req.getSession()
                .removeAttribute("verifyEmail");

        resp.sendRedirect(
                req.getContextPath()
                        + "/login?verified=1"
        );
    }
}