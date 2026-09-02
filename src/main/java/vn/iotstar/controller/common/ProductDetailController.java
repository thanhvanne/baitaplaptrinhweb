package vn.iotstar.controller.common;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import vn.iotstar.entity.Product;
import vn.iotstar.service.IProductService;
import vn.iotstar.service.impl.ProductServiceImpl;

@WebServlet("/product/detail")
public class ProductDetailController
        extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final IProductService service =
            new ProductServiceImpl();

    @Override
    protected void doGet(
            HttpServletRequest req,
            HttpServletResponse resp)
            throws ServletException, IOException {

        int id =
                Integer.parseInt(
                        req.getParameter("id")
                );

        Product product =
                service.findById(id);

        if (product == null
                || product.getStatus() != 1) {

            resp.sendError(404);
            return;
        }

        req.setAttribute(
                "product",
                product
        );

        req.getRequestDispatcher(
                "/views/product-detail.jsp"
        ).forward(req, resp);
    }
} 