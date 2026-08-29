package vn.iotstar.controller.admin;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

import vn.iotstar.entity.Category;
import vn.iotstar.service.ICategoryService;
import vn.iotstar.service.impl.CategoryServiceImpl;
import vn.iotstar.util.Constant;

@MultipartConfig
@WebServlet(urlPatterns = {
        "/admin/categories",
        "/admin/category/add",
        "/admin/category/insert",
        "/admin/category/edit",
        "/admin/category/update",
        "/admin/category/delete"
})
public class CategoryController
        extends HttpServlet {

    private static final long serialVersionUID = 1L;

    public ICategoryService cateService =
            new CategoryServiceImpl();

    @Override
    protected void doGet(
            HttpServletRequest req,
            HttpServletResponse resp)
            throws ServletException, IOException {

        String url = req.getRequestURI();

        if (url.contains("/admin/categories")) {

            List<Category> list =
                    cateService.findAll();

            req.setAttribute("listcate", list);

            req.getRequestDispatcher(
                    "/views/admin/category-list.jsp"
            ).forward(req, resp);

        } else if (url.contains(
                "/admin/category/add")) {

            req.getRequestDispatcher(
                    "/views/admin/category-add.jsp"
            ).forward(req, resp);

        } else if (url.contains(
                "/admin/category/edit")) {

            int id = Integer.parseInt(
                    req.getParameter("id")
            );

            Category category =
                    cateService.findById(id);

            req.setAttribute("cate", category);

            req.getRequestDispatcher(
                    "/views/admin/category-edit.jsp"
            ).forward(req, resp);

        } else if (url.contains(
                "/admin/category/delete")) {

            int id = Integer.parseInt(
                    req.getParameter("id")
            );

            Category category =
                    cateService.findById(id);

            if (category != null) {

                deleteFile(category.getImages());

                cateService.delete(id);
            }

            resp.sendRedirect(
                    req.getContextPath()
                    + "/admin/categories"
            );
        }
    }

    @Override
    protected void doPost(
            HttpServletRequest req,
            HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");

        String url = req.getRequestURI();

        if (url.contains(
                "/admin/category/insert")) {

            String categoryname =
                    req.getParameter(
                            "categoryname"
                    );

            int status = Integer.parseInt(
                    req.getParameter("status")
            );

            String images =
                    req.getParameter("images");

            Category category =
                    new Category();

            category.setCategoryname(
                    categoryname
            );

            category.setStatus(status);

            String savedImage =
                    saveImage(
                            req.getPart("images1"),
                            images
                    );

            category.setImages(savedImage);

            cateService.insert(category);

            resp.sendRedirect(
                    req.getContextPath()
                    + "/admin/categories"
            );

        } else if (url.contains(
                "/admin/category/update")) {

            int categoryid =
                    Integer.parseInt(
                            req.getParameter(
                                    "categoryid"
                            )
                    );

            String categoryname =
                    req.getParameter(
                            "categoryname"
                    );

            int status =
                    Integer.parseInt(
                            req.getParameter(
                                    "status"
                            )
                    );

            String images =
                    req.getParameter("images");

            Category category =
                    cateService.findById(
                            categoryid
                    );

            if (category == null) {

                resp.sendRedirect(
                        req.getContextPath()
                        + "/admin/categories"
                );

                return;
            }

            String fileold =
                    category.getImages();

            category.setCategoryname(
                    categoryname
            );

            category.setStatus(status);

            Part part =
                    req.getPart("images1");

            if (part != null
                    && part.getSize() > 0) {

                deleteFile(fileold);

                category.setImages(
                        saveImage(part, null)
                );

            } else if (images != null
                    && !images.isBlank()
                    && !images.equals(fileold)) {

                deleteFile(fileold);

                category.setImages(images);

            } else {

                category.setImages(fileold);
            }

            cateService.update(category);

            resp.sendRedirect(
                    req.getContextPath()
                    + "/admin/categories"
            );
        }
    }

    private String saveImage(
            Part part,
            String imageLink)
            throws IOException {

        if (part != null && part.getSize() > 0) {

            String filename =
                    Paths.get(
                            part.getSubmittedFileName()
                    ).getFileName().toString();

            String extension = "";

            int index =
                    filename.lastIndexOf('.');

            if (index >= 0) {
                extension =
                        filename.substring(index);
            }

            String fname =
                    System.currentTimeMillis()
                    + extension;

            File uploadDir =
                    new File(
                            Constant.UPLOAD_DIR
                            + File.separator
                            + "category"
                    );

            if (!uploadDir.exists()) {
                uploadDir.mkdirs();
            }

            part.write(
                    uploadDir.getAbsolutePath()
                    + File.separator
                    + fname
            );

            return "category/" + fname;
        }

        if (imageLink != null
                && !imageLink.isBlank()) {

            return imageLink.trim();
        }

        return null;
    }

    private void deleteFile(String image)
            throws IOException {

        if (image == null
                || image.isBlank()
                || image.startsWith("http://")
                || image.startsWith("https://")) {

            return;
        }

        Path path =
                Paths.get(
                        Constant.UPLOAD_DIR,
                        image
                );

        Files.deleteIfExists(path);
    }
}