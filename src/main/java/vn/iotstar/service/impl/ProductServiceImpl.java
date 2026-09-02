package vn.iotstar.service.impl;

import java.util.List;

import vn.iotstar.dao.IProductDao;
import vn.iotstar.dao.impl.ProductDao;
import vn.iotstar.entity.Product;
import vn.iotstar.service.IProductService;

public class ProductServiceImpl
        implements IProductService {

    private final IProductDao dao =
            new ProductDao();

    @Override
    public void insert(Product product) {
        dao.insert(product);
    }

    @Override
    public void update(Product product) {
        dao.update(product);
    }

    @Override
    public void delete(int id) {
        dao.delete(id);
    }

    @Override
    public Product findById(int id) {
        return dao.findById(id);
    }

    @Override
    public List<Product> findAll() {
        return dao.findAll();
    }

    @Override
    public List<Product> findAll(
            int page,
            int pageSize) {

        return dao.findAll(page, pageSize);
    }

    @Override
    public List<Product> findNewest(
            int limit) {

        return dao.findNewest(limit);
    }

    @Override
    public int count() {
        return dao.count();
    }
}