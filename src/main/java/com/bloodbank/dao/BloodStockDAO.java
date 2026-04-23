package com.bloodbank.dao;

import com.bloodbank.model.BloodStock;
import com.bloodbank.model.BloodType;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.query.Query;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;
import java.util.List;

@Repository
@Transactional
public class BloodStockDAO {
    
    @Autowired
    private SessionFactory sessionFactory;
    
    private Session getSession() {
        return sessionFactory.getCurrentSession();
    }
    
    public void save(BloodStock stock) {
        getSession().saveOrUpdate(stock);
    }
    
    public BloodStock findById(int id) {
        return getSession().get(BloodStock.class, id);
    }
    
    public BloodStock findByBloodType(String bloodType) {
        String hql = "FROM BloodStock bs WHERE bs.bloodType.type = :type";
        Query<BloodStock> query = getSession().createQuery(hql, BloodStock.class);
        query.setParameter("type", bloodType);
        return query.uniqueResult();
    }
    
    public List<BloodStock> findAll() {
        return getSession().createQuery("FROM BloodStock", BloodStock.class).list();
    }
    
    public List<BloodStock> findLowStock() {
        String hql = "FROM BloodStock bs WHERE bs.quantityUnits <= bs.minThreshold";
        return getSession().createQuery(hql, BloodStock.class).list();
    }
    
    public void update(BloodStock stock) {
        getSession().update(stock);
    }
    
    // FIXED: This method deducts stock
    public boolean deductStock(String bloodType, int quantity) {
        BloodStock stock = findByBloodType(bloodType);
        if (stock != null && stock.getQuantityUnits() >= quantity) {
            int newQuantity = stock.getQuantityUnits() - quantity;
            stock.setQuantityUnits(newQuantity);
            update(stock);
            System.out.println("Deducted " + quantity + " from " + bloodType + ". New stock: " + newQuantity);
            return true;
        }
        System.out.println("Cannot deduct: Stock=" + (stock != null ? stock.getQuantityUnits() : "null") + ", Requested=" + quantity);
        return false;
    }
    
    // FIXED: This method adds stock
    public boolean addStock(String bloodType, int quantity) {
        BloodStock stock = findByBloodType(bloodType);
        if (stock != null) {
            int newQuantity = stock.getQuantityUnits() + quantity;
            stock.setQuantityUnits(newQuantity);
            update(stock);
            System.out.println("Added " + quantity + " to " + bloodType + ". New stock: " + newQuantity);
            return true;
        }
        return false;
    }
}