/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.business.user.role
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD

public class AdminRoleFactory : JObject {
    private static AdminRoleFactory? instance;
    private static bool staticSet_instance = false;
    private static AdminRoleFactory staticGet_instance() {
        if (!AdminRoleFactory.staticSet_instance) {
            AdminRoleFactory.staticSet_instance = true;
            AdminRoleFactory.instance = new AdminRoleFactory();
        }
        return AdminRoleFactory.instance;
    }
    private BasicArrayList adminRoles;
    private BasicArrayList storeAdminRoles;
    private BasicArrayList storeManagementRoles;
    private BasicArrayList productManagementRoles;
    private BasicArrayList reviewManagementRoles;
    private BasicArrayList customerManagementRoles;
    private BasicArrayList workflowManagementRoles;
    private BasicArrayList orderManagementRoles;
    private BasicArrayList adjusterManagementRoles;
    private BasicArrayList shippingManagementRoles;
    private BasicArrayList webManagementRoles;

    // Java field initializers run after the base constructor
    private void initFieldsAdminRoleFactory() {
    this.adminRoles = new BasicArrayListD();
    this.storeAdminRoles = new BasicArrayListD();
    this.storeManagementRoles = new BasicArrayListD();
    this.productManagementRoles = new BasicArrayListD();
    this.reviewManagementRoles = new BasicArrayListD();
    this.customerManagementRoles = new BasicArrayListD();
    this.workflowManagementRoles = new BasicArrayListD();
    this.orderManagementRoles = new BasicArrayListD();
    this.adjusterManagementRoles = new BasicArrayListD();
    this.shippingManagementRoles = new BasicArrayListD();
    this.webManagementRoles = new BasicArrayListD();
    }
    

    public static AdminRoleFactory getInstance() {
        return AdminRoleFactory.staticGet_instance();
    }
    

    public AdminRoleFactory() {
        base();
        this.initFieldsAdminRoleFactory();
        BasicUserRoleFactory basicUserRoleFactory = BasicUserRoleFactory.getInstance();
        this.adminRoles.add(JBox.of(basicUserRoleFactory.ADMINISTRATOR));
        this.storeAdminRoles.add(JBox.of(basicUserRoleFactory.ADMINISTRATOR));
        this.storeAdminRoles.add(JBox.of(basicUserRoleFactory.STOREMANAGER));
        this.storeManagementRoles.add(JBox.of(basicUserRoleFactory.ADMINISTRATOR));
        this.storeManagementRoles.add(JBox.of(basicUserRoleFactory.STOREMANAGER));
        this.storeManagementRoles.add(JBox.of(basicUserRoleFactory.CUSTOMERMANAGER));
        this.storeManagementRoles.add(JBox.of(basicUserRoleFactory.ADJUSTER));
        this.storeManagementRoles.add(JBox.of(basicUserRoleFactory.PRODUCTMANAGER));
        this.storeManagementRoles.add(JBox.of(basicUserRoleFactory.REVIEWER));
        this.storeManagementRoles.add(JBox.of(basicUserRoleFactory.SHIPPING));
        this.productManagementRoles.add(JBox.of(basicUserRoleFactory.ADMINISTRATOR));
        this.productManagementRoles.add(JBox.of(basicUserRoleFactory.STOREMANAGER));
        this.productManagementRoles.add(JBox.of(basicUserRoleFactory.PRODUCTMANAGER));
        this.reviewManagementRoles.add(JBox.of(basicUserRoleFactory.ADMINISTRATOR));
        this.reviewManagementRoles.add(JBox.of(basicUserRoleFactory.STOREMANAGER));
        this.reviewManagementRoles.add(JBox.of(basicUserRoleFactory.REVIEWER));
        this.customerManagementRoles.add(JBox.of(basicUserRoleFactory.ADMINISTRATOR));
        this.customerManagementRoles.add(JBox.of(basicUserRoleFactory.STOREMANAGER));
        this.customerManagementRoles.add(JBox.of(basicUserRoleFactory.CUSTOMERMANAGER));
        this.workflowManagementRoles.add(JBox.of(basicUserRoleFactory.ADMINISTRATOR));
        this.workflowManagementRoles.add(JBox.of(basicUserRoleFactory.STOREMANAGER));
        this.workflowManagementRoles.add(JBox.of(basicUserRoleFactory.WORKFLOWEDITOR));
        this.orderManagementRoles.add(JBox.of(basicUserRoleFactory.ADMINISTRATOR));
        this.orderManagementRoles.add(JBox.of(basicUserRoleFactory.STOREMANAGER));
        this.adjusterManagementRoles.add(JBox.of(basicUserRoleFactory.ADMINISTRATOR));
        this.adjusterManagementRoles.add(JBox.of(basicUserRoleFactory.STOREMANAGER));
        this.adjusterManagementRoles.add(JBox.of(basicUserRoleFactory.ADJUSTER));
        this.shippingManagementRoles.add(JBox.of(basicUserRoleFactory.ADMINISTRATOR));
        this.shippingManagementRoles.add(JBox.of(basicUserRoleFactory.STOREMANAGER));
        this.shippingManagementRoles.add(JBox.of(basicUserRoleFactory.SHIPPING));
        this.webManagementRoles.add(JBox.of(basicUserRoleFactory.ADMINISTRATOR));
        this.webManagementRoles.add(JBox.of(basicUserRoleFactory.STOREMANAGER));
        this.webManagementRoles.add(JBox.of(basicUserRoleFactory.WEBMANAGER));
        this.webManagementRoles.add(JBox.of(basicUserRoleFactory.WORKFLOWEDITOR));
        this.webManagementRoles.add(JBox.of(basicUserRoleFactory.VIEWEDITOR));
    }
    

    public virtual BasicArrayList getProductManagementRoles() {
        return this.productManagementRoles;
    }
    

    public virtual BasicArrayList getAdminRoles() {
        return this.adminRoles;
    }
    

    public virtual BasicArrayList getStoreAdminRoles() {
        return this.storeAdminRoles;
    }
    

    public virtual BasicArrayList getStoreManagementRoles() {
        return this.storeManagementRoles;
    }
    

    public virtual BasicArrayList getReviewManagementRoles() {
        return this.reviewManagementRoles;
    }
    

    public virtual BasicArrayList getCustomerManagementRoles() {
        return this.customerManagementRoles;
    }
    

    public virtual BasicArrayList getWorkflowManagementRoles() {
        return this.workflowManagementRoles;
    }
    

    public virtual BasicArrayList getWebManagementRoles() {
        return this.webManagementRoles;
    }
    

    public virtual BasicArrayList getShippingManagementRoles() {
        return this.shippingManagementRoles;
    }
    

    public virtual BasicArrayList getAdjusterManagementRoles() {
        return this.adjusterManagementRoles;
    }
    

    public virtual BasicArrayList getOrderManagementRoles() {
        return this.orderManagementRoles;
    }
}

