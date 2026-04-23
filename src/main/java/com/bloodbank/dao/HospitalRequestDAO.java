package com.bloodbank.dao;

import com.bloodbank.model.HospitalRequest;
import com.bloodbank.model.HospitalRequest.RequestStatus;
import com.bloodbank.model.HospitalRequest.UrgencyLevel;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.query.Query;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;
import java.util.List;

@Repository
@Transactional
public class HospitalRequestDAO {
    
    @Autowired
    private SessionFactory sessionFactory;
    
    private Session getSession() {
        return sessionFactory.getCurrentSession();
    }
    
    public void save(HospitalRequest request) {
        getSession().saveOrUpdate(request);
    }
    
    public HospitalRequest findById(int id) {
        return getSession().get(HospitalRequest.class, id);
    }
    
    public List<HospitalRequest> findAll() {
        return getSession().createQuery("FROM HospitalRequest ORDER BY requestTime DESC", HospitalRequest.class).list();
    }
    
    public List<HospitalRequest> findPendingRequests() {
        String hql = "FROM HospitalRequest hr WHERE hr.status = :status ORDER BY hr.urgencyLevel DESC, hr.requestTime ASC";
        Query<HospitalRequest> query = getSession().createQuery(hql, HospitalRequest.class);
        query.setParameter("status", RequestStatus.PENDING);
        return query.list();
    }
    
    public void update(HospitalRequest request) {
        getSession().update(request);
    }
    
    public void updateStatus(int id, RequestStatus status) {
        HospitalRequest request = findById(id);
        if (request != null) {
            request.setStatus(status);
            update(request);
        }
    }
}