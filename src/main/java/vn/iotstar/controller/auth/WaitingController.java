package vn.iotstar.controller.auth;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import vn.iotstar.model.User;
import vn.iotstar.service.UserService;
import vn.iotstar.service.impl.UserServiceImpl;
import vn.iotstar.util.Constant;

@WebServlet(urlPatterns = "/waiting")
public class WaitingController extends HttpServlet {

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

        if (session == null) {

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

        if (account == null) {

            String username =
                    (String)
                    session.getAttribute(
                            Constant.SESSION_USERNAME
                    );

            if (username != null) {

                account =
                        service.get(username);

                if (account != null) {

                    session.setAttribute(
                            Constant.SESSION_ACCOUNT,
                            account
                    );
                }
            }
        }

        if (account == null) {

            resp.sendRedirect(
                    req.getContextPath()
                    + "/login"
            );

            return;
        }

        if (account.getRoleid() == 1) {

            resp.sendRedirect(
                    req.getContextPath()
                    + "/admin/categories"
            );

        } else {

            resp.sendRedirect(
                    req.getContextPath()
                    + "/home"
            );
        }
    }
}