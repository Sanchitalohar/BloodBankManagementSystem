package com.bloodbank.dao;

import com.bloodbank.model.User;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.query.Query;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

@Repository
@Transactional
public class UserDAO {
    
    @Autowired
    private SessionFactory sessionFactory;
    
    private Session getSession() {
        return sessionFactory.getCurrentSession();
    }
    
    public void save(User user) {
        getSession().saveOrUpdate(user);
    }
    
    public User findById(int id) {
        return getSession().get(User.class, id);
    }
    
    public User findByUsername(String username) {
        String hql = "FROM User u WHERE u.username = :username";
        Query<User> query = getSession().createQuery(hql, User.class);
        query.setParameter("username", username);
        return query.uniqueResult();
    }
    
    public User findByEmail(String email) {
        String hql = "FROM User u WHERE u.email = :email";
        Query<User> query = getSession().createQuery(hql, User.class);
        query.setParameter("email", email);
        return query.uniqueResult();
    }
    
    public User login(String username, String password) {
        String hql = "FROM User u WHERE u.username = :username AND u.password = :password AND u.active = true";
        Query<User> query = getSession().createQuery(hql, User.class);
        query.setParameter("username", username);
        query.setParameter("password", password);
        return query.uniqueResult();
    }
    
    public void update(User user) {
        getSession().update(user);
    }
}