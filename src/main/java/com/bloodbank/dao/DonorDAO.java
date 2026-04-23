package com.bloodbank.dao;

import com.bloodbank.model.BloodType;
import com.bloodbank.model.Donor;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.query.Query;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;
import java.util.List;

@Repository
@Transactional
public class DonorDAO {
    
    @Autowired
    private SessionFactory sessionFactory;
    
    private Session getSession() {
        return sessionFactory.getCurrentSession();
    }
    
    public void save(Donor donor) {
        getSession().saveOrUpdate(donor);
    }
    
    public Donor findById(int id) {
        return getSession().get(Donor.class, id);
    }
    
    public List<Donor> findAll() {
        return getSession().createQuery("FROM Donor", Donor.class).list();
    }
    
    public List<Donor> findByBloodType(BloodType bloodType) {
        String hql = "FROM Donor d WHERE d.bloodType.id = :id AND d.eligible = true";
        Query<Donor> query = getSession().createQuery(hql, Donor.class);
        query.setParameter("id", bloodType.getId());
        return query.list();
    }
    
    public List<Donor> findEligibleDonors() {
        String hql = "FROM Donor d WHERE d.eligible = true";
        return getSession().createQuery(hql, Donor.class).list();
    }
    
    public void update(Donor donor) {
        getSession().update(donor);
    }
}