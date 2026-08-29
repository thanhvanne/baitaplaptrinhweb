package vn.iotstar.controller.auth;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import vn.iotstar.model.User;
import vn.iotstar.service.UserService;
import vn.iotstar.service.impl.UserServiceImpl;
import vn.iotstar.util.Constant;

@WebServlet(urlPatterns = "/login")
public class LoginController
        extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final UserService service =
            new UserServiceImpl();

    @Override
    protected void doGet(
            HttpServletRequest req,
            HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session =
                req.getSession(false);

        if (session != null
                && session.getAttribute(
                        Constant.SESSION_ACCOUNT
                ) != null) {

            resp.sendRedirect(
                    req.getContextPath()
                    + "/waiting"
            );

            return;
        }

        Cookie[] cookies =
                req.getCookies();

        if (cookies != null) {

            for (Cookie c : cookies) {

                if (Constant.COOKIE_REMEMBER
                        .equals(c.getName())) {

                    session =
                            req.getSession(true);

                    session.setAttribute(
                            Constant.SESSION_USERNAME,
                            c.getValue()
                    );

                    resp.sendRedirect(
                            req.getContextPath()
                            + "/waiting"
                    );

                    return;
                }
            }
        }

        req.getRequestDispatcher(
                "/views/login.jsp"
        ).forward(req, resp);
    }

    @Override
    protected void doPost(
            HttpServletRequest req,
            HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        String username =
                req.getParameter("username");

        String password =
                req.getParameter("password");

        String remember =
                req.getParameter("remember");

        if (username == null
                || username.isBlank()
                || password == null
                || password.isBlank()) {

            req.setAttribute(
                    "alert",
                    "Tài khoản hoặc mật khẩu không được rỗng"
            );

            req.getRequestDispatcher(
                    "/views/login.jsp"
            ).forward(req, resp);

            return;
        }

        User user =
                service.login(
                        username.trim(),
                        password.trim()
                );

        if (user != null) {

            HttpSession session =
                    req.getSession(true);

            session.setAttribute(
                    Constant.SESSION_ACCOUNT,
                    user
            );

            if ("on".equals(remember)) {

                Cookie cookie =
                        new Cookie(
                                Constant.COOKIE_REMEMBER,
                                username.trim()
                        );

                cookie.setMaxAge(30 * 60);

                cookie.setPath(
                        req.getContextPath().isEmpty()
                        ? "/"
                        : req.getContextPath()
                );

                resp.addCookie(cookie);
            }

            resp.sendRedirect(
                    req.getContextPath()
                    + "/waiting"
            );

        } else {

            req.setAttribute(
                    "alert",
                    "Tài khoản hoặc mật khẩu không đúng"
            );

            req.getRequestDispatcher(
                    "/views/login.jsp"
            ).forward(req, resp);
        }
    }
}