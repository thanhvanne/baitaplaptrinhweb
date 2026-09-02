package vn.iotstar.controller.admin;

import java.io.File;
import java.io.IOException;
import java.math.BigDecimal;
import java.nio.file.Paths;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import vn.iotstar.entity.Category;
import vn.iotstar.entity.Product;
import vn.iotstar.service.ICategoryService;
import vn.iotstar.service.IProductService;
import vn.iotstar.service.impl.CategoryServiceImpl;
import vn.iotstar.service.impl.ProductServiceImpl;
import vn.iotstar.util.Constant;

@WebServlet({
        "/admin/products",
        "/admin/product/add",
        "/admin/product/insert",
        "/admin/product/edit",
        "/admin/product/update",
        "/admin/product/delete"
})
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024 * 2,
        maxFileSize = 1024 * 1024 * 10,
        maxRequestSize = 1024 * 1024 * 50
)
public class ProductController
        extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final IProductService productService =
            new ProductServiceImpl();

    private final ICategoryService categoryService =
            new CategoryServiceImpl();

    @Override
    protected void doGet(
            HttpServletRequest req,
            HttpServletResponse resp)
            throws ServletException, IOException {

        String uri = req.getRequestURI();

        if (uri.endsWith("/admin/products")) {

            req.setAttribute(
                    "products",
                    productService.findAll()
            );

            req.getRequestDispatcher(
                    "/views/admin/product-list.jsp"
            ).forward(req, resp);

            return;
        }

        if (uri.endsWith("/product/add")) {

            req.setAttribute(
                    "categories",
                    categoryService.findAll()
            );

            req.getRequestDispatcher(
                    "/views/admin/product-add.jsp"
            ).forward(req, resp);

            return;
        }

        int id = Integer.parseInt(
                req.getParameter("id")
        );

        if (uri.endsWith("/product/edit")) {

            req.setAttribute(
                    "product",
                    productService.findById(id)
            );

            req.setAttribute(
                    "categories",
                    categoryService.findAll()
            );

            req.getRequestDispatcher(
                    "/views/admin/product-edit.jsp"
            ).forward(req, resp);

            return;
        }

        if (uri.endsWith("/product/delete")) {

            productService.delete(id);

            resp.sendRedirect(
                    req.getContextPath()
                            + "/admin/products"
            );
        }
    }

    @Override
    protected void doPost(
            HttpServletRequest req,
            HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");

        String uri = req.getRequestURI();

        if (uri.endsWith("/product/insert")) {

            Product product =
                    readProduct(req, null);

            productService.insert(product);

        } else if (uri.endsWith(
                "/product/update")) {

            int id =
                    Integer.parseInt(
                            req.getParameter(
                                    "productId"
                            )
                    );

            Product product =
                    productService.findById(id);

            readProduct(req, product);

            productService.update(product);
        }

        resp.sendRedirect(
                req.getContextPath()
                        + "/admin/products"
        );
    }

    private Product readProduct(
            HttpServletRequest req,
            Product product)
            throws IOException, ServletException {

        if (product == null) {
            product = new Product();
        }

        product.setProductName(
                req.getParameter("productName")
        );

        product.setDescription(
                req.getParameter("description")
        );

        product.setPrice(
                new BigDecimal(
                        req.getParameter("price")
                )
        );

        product.setStatus(
                Integer.parseInt(
                        req.getParameter("status")
                )
        );

        int categoryId =
                Integer.parseInt(
                        req.getParameter(
                                "categoryId"
                        )
                );

        Category category =
                categoryService.findById(
                        categoryId
                );

        product.setCategory(category);

        Part part =
                req.getPart("images");

        if (part != null
                && part.getSize() > 0) {

            String original =
                    Paths.get(
                            part.getSubmittedFileName()
                    ).getFileName().toString();

            String ext = "";

            int dot =
                    original.lastIndexOf('.');

            if (dot >= 0) {
                ext = original.substring(dot);
            }

            String fileName =
                    System.currentTimeMillis()
                            + ext;

            File dir =
                    new File(
                            Constant.UPLOAD_DIR,
                            "product"
                    );

            if (!dir.exists()) {
                dir.mkdirs();
            }

            part.write(
                    new File(
                            dir,
                            fileName
                    ).getAbsolutePath()
            );

            product.setImages(
                    "product/" + fileName
            );
        }

        return product;
    }
}