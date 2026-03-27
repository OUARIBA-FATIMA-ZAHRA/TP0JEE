package org.example.dao;

import org.example.model.Product;
import org.example.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;

import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

public class ProductDAO extends GenericDAOImpl<Product, Long> {

    public Optional<Product> findBySku(String sku) {
        Session session = null;
        try {
            session = HibernateUtil.getSessionFactory().openSession();
            Query<Product> query = session.createQuery("from Product where sku = :sku", Product.class);
            query.setParameter("sku", sku);
            return Optional.ofNullable(query.uniqueResult());
        } catch (Exception e) {
            e.printStackTrace();
            return Optional.empty();
        } finally {
            if (session != null) {
                session.close();
            }
        }
    }

    public List<Product> findByNameContaining(String keyword) {
        Session session = null;
        try {
            session = HibernateUtil.getSessionFactory().openSession();
            Query<Product> query = session.createQuery(
                    "from Product where lower(name) like lower(:keyword) or lower(description) like lower(:keyword)",
                    Product.class
            );
            query.setParameter("keyword", "%" + keyword + "%");
            return query.list();
        } catch (Exception e) {
            e.printStackTrace();
            return new ArrayList<>();
        } finally {
            if (session != null) {
                session.close();
            }
        }
    }
    public List<Product> findLowStockProducts() {
        Session session = null;
        try {
            session = HibernateUtil.getSessionFactory().openSession();
            Query<Product> query = session.createQuery(
                    "from Product where stockQuantity <= 5", Product.class);
            return query.list();
        } catch (Exception e) {
            e.printStackTrace();
            return new ArrayList<>();
        } finally {
            if (session != null) {
                session.close();
            }
        }
    }
    public List<Product> findInStock() {
        Session session = null;
        try {
            session = HibernateUtil.getSessionFactory().openSession();
            Query<Product> query = session.createQuery(
                    "from Product where stockQuantity > 0", Product.class);
            return query.list();
        } catch (Exception e) {
            e.printStackTrace();
            return new ArrayList<>();
        } finally {
            if (session != null) {
                session.close();
            }
        }
    }
}