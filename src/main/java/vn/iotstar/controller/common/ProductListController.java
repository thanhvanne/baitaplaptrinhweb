package vn.iotstar.controller.common;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import vn.iotstar.service.IProductService;
import vn.iotstar.service.impl.ProductServiceImpl;

@WebServlet("/product")
public class ProductListController
        extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final IProductService service =
            new ProductServiceImpl();

    @Override
    protected void doGet(
            HttpServletRequest req,
            HttpServletResponse resp)
            throws ServletException, IOException {

        int page = 1;
        int pageSize = 6;

        try {

            page = Integer.parseInt(
                    req.getParameter("page")
            );

        } catch (Exception ignored) {
        }

        if (page < 1) {
            page = 1;
        }

        int totalItems =
                service.count();

        int totalPages =
                (int) Math.ceil(
                        totalItems / 6.0
                );

        req.setAttribute(
                "products",
                service.findAll(page, pageSize)
        );

        req.setAttribute(
                "currentPage",
                page
        );

        req.setAttribute(
                "totalPages",
                totalPages
        );

        req.getRequestDispatcher(
                "/views/product.jsp"
        ).forward(req, resp);
    }
}