package vn.iotstar.controller.auth;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import vn.iotstar.entity.User;
import vn.iotstar.service.IUserService;
import vn.iotstar.service.impl.UserServiceImpl;
import vn.iotstar.util.Constant;

@WebServlet("/login")
public class LoginController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final IUserService service =
            new UserServiceImpl();

    @Override
    protected void doGet(
            HttpServletRequest req,
            HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        if (session != null
                && session.getAttribute(
                Constant.SESSION_ACCOUNT) != null) {

            resp.sendRedirect(
                    req.getContextPath() + "/waiting"
            );

            return;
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

        String username =
                req.getParameter("username");

        String password =
                req.getParameter("password");

        String remember =
                req.getParameter("remember");

        User user =
                service.findByUsername(username);

        if (user != null && !user.isActive()) {

            req.setAttribute(
                    "alert",
                    "Tài khoản chưa được kích hoạt."
            );

            req.getRequestDispatcher(
                    "/views/login.jsp"
            ).forward(req, resp);

            return;
        }

        user = service.login(username, password);

        if (user == null) {

            req.setAttribute(
                    "alert",
                    "Tài khoản hoặc mật khẩu không đúng."
            );

            req.getRequestDispatcher(
                    "/views/login.jsp"
            ).forward(req, resp);

            return;
        }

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
                            username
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
                req.getContextPath() + "/waiting"
        );
    }
}