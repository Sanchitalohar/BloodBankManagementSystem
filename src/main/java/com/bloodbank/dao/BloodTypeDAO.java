package com.bloodbank.dao;

import com.bloodbank.model.BloodType;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;
import java.util.List;

@Repository
@Transactional
public class BloodTypeDAO {
    
    @Autowired
    private SessionFactory sessionFactory;
    
    private Session getSession() {
        return sessionFactory.getCurrentSession();
    }
    
    public BloodType findById(int id) {
        return getSession().get(BloodType.class, id);
    }
    
    public List<BloodType> findAll() {
        return getSession().createQuery("FROM BloodType", BloodType.class).list();
    }
    
    public BloodType findByType(String type) {
        String hql = "FROM BloodType bt WHERE bt.type = :type";
        return getSession().createQuery(hql, BloodType.class)
                .setParameter("type", type)
                .uniqueResult();
    }
}