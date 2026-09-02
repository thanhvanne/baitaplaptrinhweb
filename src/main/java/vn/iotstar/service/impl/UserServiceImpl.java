package vn.iotstar.service.impl;

import vn.iotstar.dao.IUserDao;
import vn.iotstar.dao.impl.UserDao;
import vn.iotstar.entity.User;
import vn.iotstar.service.IUserService;

public class UserServiceImpl implements IUserService {

    private final IUserDao userDao = new UserDao();

    @Override
    public User login(String username, String password) {

        User user = userDao.findByUsername(username);

        if (user != null
                && user.isActive()
                && password != null
                && password.equals(user.getPassWord())) {

            return user;
        }

        return null;
    }

    @Override
    public User findByUsername(String username) {
        return userDao.findByUsername(username);
    }

    @Override
    public User findByEmail(String email) {
        return userDao.findByEmail(email);
    }

    @Override
    public boolean register(User user) {

        if (findByUsername(user.getUserName()) != null) {
            return false;
        }

        if (findByEmail(user.getEmail()) != null) {
            return false;
        }

        userDao.insert(user);

        return true;
    }

    @Override
    public void update(User user) {
        userDao.update(user);
    }
}