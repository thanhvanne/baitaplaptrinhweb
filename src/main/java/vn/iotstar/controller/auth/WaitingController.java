package vn.iotstar.controller.auth;

import java.io.IOException;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import vn.iotstar.entity.User;
import vn.iotstar.util.Constant;

@WebServlet("/waiting")
public class WaitingController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(
            HttpServletRequest req,
            HttpServletResponse resp)
            throws IOException {

        HttpSession session = req.getSession(false);

        if (session == null) {

            resp.sendRedirect(
                    req.getContextPath() + "/login"
            );

            return;
        }

        User account =
                (User) session.getAttribute(
                        Constant.SESSION_ACCOUNT
                );

        if (account == null) {

            resp.sendRedirect(
                    req.getContextPath() + "/login"
            );

            return;
        }

        if (account.getRoleid() == 1) {

        	resp.sendRedirect(
        		    req.getContextPath()
        		        + "/admin/home"
        		);

        } else {

            resp.sendRedirect(
                    req.getContextPath()
                            + "/home"
            );
        }
    }
}