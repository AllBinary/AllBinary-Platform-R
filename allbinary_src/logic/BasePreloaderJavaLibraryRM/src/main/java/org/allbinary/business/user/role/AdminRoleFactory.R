#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.business.user.role

AdminRoleFactory.jclass <- JR.newClass("AdminRoleFactory", function() JObject.jclass, function() list(),
    list(adminRoles = NULL, storeAdminRoles = NULL, storeManagementRoles = NULL, productManagementRoles = NULL, reviewManagementRoles = NULL, customerManagementRoles = NULL, workflowManagementRoles = NULL, orderManagementRoles = NULL, adjusterManagementRoles = NULL, shippingManagementRoles = NULL, webManagementRoles = NULL), FALSE)
AdminRoleFactory.jcell_instance <- NULL
AdminRoleFactory.jclinitDone <- FALSE
AdminRoleFactory.jclinit <- function() {
    if (!AdminRoleFactory.jclinitDone) {
        AdminRoleFactory.jclinitDone <<- TRUE
        AdminRoleFactory.jcell_instance <<- AdminRoleFactory.jnew_0()
    }
    invisible(NULL)
}
AdminRoleFactory.jstatic_instance <- function() { AdminRoleFactory.jclinit(); AdminRoleFactory.jcell_instance }
AdminRoleFactory.jsetstatic_instance <- function(jvalue) { AdminRoleFactory.jclinit(); AdminRoleFactory.jcell_instance <<- jvalue; invisible(jvalue) }

AdminRoleFactory.jfields <- function(this) {
    this$adminRoles <- BasicArrayListD.jnew_0()
    this$storeAdminRoles <- BasicArrayListD.jnew_0()
    this$storeManagementRoles <- BasicArrayListD.jnew_0()
    this$productManagementRoles <- BasicArrayListD.jnew_0()
    this$reviewManagementRoles <- BasicArrayListD.jnew_0()
    this$customerManagementRoles <- BasicArrayListD.jnew_0()
    this$workflowManagementRoles <- BasicArrayListD.jnew_0()
    this$orderManagementRoles <- BasicArrayListD.jnew_0()
    this$adjusterManagementRoles <- BasicArrayListD.jnew_0()
    this$shippingManagementRoles <- BasicArrayListD.jnew_0()
    this$webManagementRoles <- BasicArrayListD.jnew_0()
    invisible(NULL)
}

AdminRoleFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AdminRoleFactory.jfields(this)
        basicUserRoleFactory <- BasicUserRoleFactory.jm_getInstance_0()
        JR.send(this$adminRoles, "jm_add_1", JR.get(basicUserRoleFactory, "ADMINISTRATOR"))
        JR.send(this$storeAdminRoles, "jm_add_1", JR.get(basicUserRoleFactory, "ADMINISTRATOR"))
        JR.send(this$storeAdminRoles, "jm_add_1", JR.get(basicUserRoleFactory, "STOREMANAGER"))
        JR.send(this$storeManagementRoles, "jm_add_1", JR.get(basicUserRoleFactory, "ADMINISTRATOR"))
        JR.send(this$storeManagementRoles, "jm_add_1", JR.get(basicUserRoleFactory, "STOREMANAGER"))
        JR.send(this$storeManagementRoles, "jm_add_1", JR.get(basicUserRoleFactory, "CUSTOMERMANAGER"))
        JR.send(this$storeManagementRoles, "jm_add_1", JR.get(basicUserRoleFactory, "ADJUSTER"))
        JR.send(this$storeManagementRoles, "jm_add_1", JR.get(basicUserRoleFactory, "PRODUCTMANAGER"))
        JR.send(this$storeManagementRoles, "jm_add_1", JR.get(basicUserRoleFactory, "REVIEWER"))
        JR.send(this$storeManagementRoles, "jm_add_1", JR.get(basicUserRoleFactory, "SHIPPING"))
        JR.send(this$productManagementRoles, "jm_add_1", JR.get(basicUserRoleFactory, "ADMINISTRATOR"))
        JR.send(this$productManagementRoles, "jm_add_1", JR.get(basicUserRoleFactory, "STOREMANAGER"))
        JR.send(this$productManagementRoles, "jm_add_1", JR.get(basicUserRoleFactory, "PRODUCTMANAGER"))
        JR.send(this$reviewManagementRoles, "jm_add_1", JR.get(basicUserRoleFactory, "ADMINISTRATOR"))
        JR.send(this$reviewManagementRoles, "jm_add_1", JR.get(basicUserRoleFactory, "STOREMANAGER"))
        JR.send(this$reviewManagementRoles, "jm_add_1", JR.get(basicUserRoleFactory, "REVIEWER"))
        JR.send(this$customerManagementRoles, "jm_add_1", JR.get(basicUserRoleFactory, "ADMINISTRATOR"))
        JR.send(this$customerManagementRoles, "jm_add_1", JR.get(basicUserRoleFactory, "STOREMANAGER"))
        JR.send(this$customerManagementRoles, "jm_add_1", JR.get(basicUserRoleFactory, "CUSTOMERMANAGER"))
        JR.send(this$workflowManagementRoles, "jm_add_1", JR.get(basicUserRoleFactory, "ADMINISTRATOR"))
        JR.send(this$workflowManagementRoles, "jm_add_1", JR.get(basicUserRoleFactory, "STOREMANAGER"))
        JR.send(this$workflowManagementRoles, "jm_add_1", JR.get(basicUserRoleFactory, "WORKFLOWEDITOR"))
        JR.send(this$orderManagementRoles, "jm_add_1", JR.get(basicUserRoleFactory, "ADMINISTRATOR"))
        JR.send(this$orderManagementRoles, "jm_add_1", JR.get(basicUserRoleFactory, "STOREMANAGER"))
        JR.send(this$adjusterManagementRoles, "jm_add_1", JR.get(basicUserRoleFactory, "ADMINISTRATOR"))
        JR.send(this$adjusterManagementRoles, "jm_add_1", JR.get(basicUserRoleFactory, "STOREMANAGER"))
        JR.send(this$adjusterManagementRoles, "jm_add_1", JR.get(basicUserRoleFactory, "ADJUSTER"))
        JR.send(this$shippingManagementRoles, "jm_add_1", JR.get(basicUserRoleFactory, "ADMINISTRATOR"))
        JR.send(this$shippingManagementRoles, "jm_add_1", JR.get(basicUserRoleFactory, "STOREMANAGER"))
        JR.send(this$shippingManagementRoles, "jm_add_1", JR.get(basicUserRoleFactory, "SHIPPING"))
        JR.send(this$webManagementRoles, "jm_add_1", JR.get(basicUserRoleFactory, "ADMINISTRATOR"))
        JR.send(this$webManagementRoles, "jm_add_1", JR.get(basicUserRoleFactory, "STOREMANAGER"))
        JR.send(this$webManagementRoles, "jm_add_1", JR.get(basicUserRoleFactory, "WEBMANAGER"))
        JR.send(this$webManagementRoles, "jm_add_1", JR.get(basicUserRoleFactory, "WORKFLOWEDITOR"))
        JR.send(this$webManagementRoles, "jm_add_1", JR.get(basicUserRoleFactory, "VIEWEDITOR"))
    invisible(this)
}
AdminRoleFactory.jnew_0 <- function() { this <- JR.newObject(AdminRoleFactory.jclass); AdminRoleFactory.jinit_0(this); this }

AdminRoleFactory.jm_getInstance_0 <- function() {
        return(AdminRoleFactory.jstatic_instance())
}

AdminRoleFactory.jvm_getProductManagementRoles_0 <- function(this) {
        return(this$productManagementRoles)
}
JR.defineMethod(AdminRoleFactory.jclass, "jm_getProductManagementRoles_0", AdminRoleFactory.jvm_getProductManagementRoles_0)

AdminRoleFactory.jvm_getAdminRoles_0 <- function(this) {
        return(this$adminRoles)
}
JR.defineMethod(AdminRoleFactory.jclass, "jm_getAdminRoles_0", AdminRoleFactory.jvm_getAdminRoles_0)

AdminRoleFactory.jvm_getStoreAdminRoles_0 <- function(this) {
        return(this$storeAdminRoles)
}
JR.defineMethod(AdminRoleFactory.jclass, "jm_getStoreAdminRoles_0", AdminRoleFactory.jvm_getStoreAdminRoles_0)

AdminRoleFactory.jvm_getStoreManagementRoles_0 <- function(this) {
        return(this$storeManagementRoles)
}
JR.defineMethod(AdminRoleFactory.jclass, "jm_getStoreManagementRoles_0", AdminRoleFactory.jvm_getStoreManagementRoles_0)

AdminRoleFactory.jvm_getReviewManagementRoles_0 <- function(this) {
        return(this$reviewManagementRoles)
}
JR.defineMethod(AdminRoleFactory.jclass, "jm_getReviewManagementRoles_0", AdminRoleFactory.jvm_getReviewManagementRoles_0)

AdminRoleFactory.jvm_getCustomerManagementRoles_0 <- function(this) {
        return(this$customerManagementRoles)
}
JR.defineMethod(AdminRoleFactory.jclass, "jm_getCustomerManagementRoles_0", AdminRoleFactory.jvm_getCustomerManagementRoles_0)

AdminRoleFactory.jvm_getWorkflowManagementRoles_0 <- function(this) {
        return(this$workflowManagementRoles)
}
JR.defineMethod(AdminRoleFactory.jclass, "jm_getWorkflowManagementRoles_0", AdminRoleFactory.jvm_getWorkflowManagementRoles_0)

AdminRoleFactory.jvm_getWebManagementRoles_0 <- function(this) {
        return(this$webManagementRoles)
}
JR.defineMethod(AdminRoleFactory.jclass, "jm_getWebManagementRoles_0", AdminRoleFactory.jvm_getWebManagementRoles_0)

AdminRoleFactory.jvm_getShippingManagementRoles_0 <- function(this) {
        return(this$shippingManagementRoles)
}
JR.defineMethod(AdminRoleFactory.jclass, "jm_getShippingManagementRoles_0", AdminRoleFactory.jvm_getShippingManagementRoles_0)

AdminRoleFactory.jvm_getAdjusterManagementRoles_0 <- function(this) {
        return(this$adjusterManagementRoles)
}
JR.defineMethod(AdminRoleFactory.jclass, "jm_getAdjusterManagementRoles_0", AdminRoleFactory.jvm_getAdjusterManagementRoles_0)

AdminRoleFactory.jvm_getOrderManagementRoles_0 <- function(this) {
        return(this$orderManagementRoles)
}
JR.defineMethod(AdminRoleFactory.jclass, "jm_getOrderManagementRoles_0", AdminRoleFactory.jvm_getOrderManagementRoles_0)



