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

BasicUserRoleFactory.jclass <- JR.newClass("BasicUserRoleFactory", function() JObject.jclass, function() list(),
    list(INACTIVITYTIMEOUT = 0, CUSTOMERTIMEOUT = 0, CUSTOMERMAXSESSIONTIME = 0, MAXSESSIONTIME = 0, INSTALLER = NULL, ADMINISTRATOR = NULL, CUSTOMER = NULL, SUBSCRIBERCUSTOMER = NULL, WHOLESALECUSTOMER = NULL, STOREMANAGER = NULL, PRODUCTMANAGER = NULL, CUSTOMERMANAGER = NULL, PAYMENTMANAGER = NULL, ORDERMANAGER = NULL, WEBMANAGER = NULL, REVIEWER = NULL, SHIPPING = NULL, ADJUSTER = NULL, WORKFLOWEDITOR = NULL, WIZARD = NULL, VIEWEDITOR = NULL), FALSE)
BasicUserRoleFactory.jcell_instance <- NULL
BasicUserRoleFactory.jclinitDone <- FALSE
BasicUserRoleFactory.jclinit <- function() {
    if (!BasicUserRoleFactory.jclinitDone) {
        BasicUserRoleFactory.jclinitDone <<- TRUE
        BasicUserRoleFactory.jcell_instance <<- BasicUserRoleFactory.jnew_0()
    }
    invisible(NULL)
}
BasicUserRoleFactory.jstatic_instance <- function() { BasicUserRoleFactory.jclinit(); BasicUserRoleFactory.jcell_instance }
BasicUserRoleFactory.jsetstatic_instance <- function(jvalue) { BasicUserRoleFactory.jclinit(); BasicUserRoleFactory.jcell_instance <<- jvalue; invisible(jvalue) }

BasicUserRoleFactory.jfields <- function(this) {
    this$INACTIVITYTIMEOUT <- 360000000
    this$CUSTOMERTIMEOUT <- 360000000
    this$CUSTOMERMAXSESSIONTIME <- 360000000
    this$MAXSESSIONTIME <- 360000000
    this$INSTALLER <- BasicUserRole.jnew_4("Installer", 16, this$MAXSESSIONTIME, this$INACTIVITYTIMEOUT)
    this$ADMINISTRATOR <- BasicUserRole.jnew_4("Administrator", 0, this$MAXSESSIONTIME, this$INACTIVITYTIMEOUT)
    this$CUSTOMER <- BasicUserRole.jnew_5("CustomerUser", "Customer User", 1, this$CUSTOMERTIMEOUT, this$CUSTOMERMAXSESSIONTIME)
    this$SUBSCRIBERCUSTOMER <- BasicUserRole.jnew_5("SubscriberUser", "Subscriber User", 2, this$CUSTOMERTIMEOUT, this$CUSTOMERMAXSESSIONTIME)
    this$WHOLESALECUSTOMER <- BasicUserRole.jnew_5("WholesaleUser", "Wholesale User", 3, this$CUSTOMERTIMEOUT, this$CUSTOMERMAXSESSIONTIME)
    this$STOREMANAGER <- BasicUserRole.jnew_5("StoreManager", "Store Manager", 4, this$MAXSESSIONTIME, this$INACTIVITYTIMEOUT)
    this$PRODUCTMANAGER <- BasicUserRole.jnew_5("ProductManager", "Product Manager", 5, this$MAXSESSIONTIME, this$INACTIVITYTIMEOUT)
    this$CUSTOMERMANAGER <- BasicUserRole.jnew_5("UserManager", "User Manager", 6, this$MAXSESSIONTIME, this$INACTIVITYTIMEOUT)
    this$PAYMENTMANAGER <- BasicUserRole.jnew_5("PaymentManager", "Payment Manager", 7, this$MAXSESSIONTIME, this$INACTIVITYTIMEOUT)
    this$ORDERMANAGER <- BasicUserRole.jnew_5("OrderManager", "Order Manager", 8, this$MAXSESSIONTIME, this$INACTIVITYTIMEOUT)
    this$WEBMANAGER <- BasicUserRole.jnew_5("WebManager", "Web Manager", 9, this$MAXSESSIONTIME, this$INACTIVITYTIMEOUT)
    this$REVIEWER <- BasicUserRole.jnew_4("Reviewer", 10, this$MAXSESSIONTIME, this$INACTIVITYTIMEOUT)
    this$SHIPPING <- BasicUserRole.jnew_4("Shipping", 11, this$MAXSESSIONTIME, this$INACTIVITYTIMEOUT)
    this$ADJUSTER <- BasicUserRole.jnew_4("Adjuster", 12, this$MAXSESSIONTIME, this$INACTIVITYTIMEOUT)
    this$WORKFLOWEDITOR <- BasicUserRole.jnew_5("WorkFlowEditor", "WorkFlow Editor", 13, this$MAXSESSIONTIME, this$INACTIVITYTIMEOUT)
    this$WIZARD <- BasicUserRole.jnew_5("WizardUser", "Wizard User", 14, this$MAXSESSIONTIME, this$INACTIVITYTIMEOUT)
    this$VIEWEDITOR <- BasicUserRole.jnew_5("ViewEditor", "View Editor", 15, this$MAXSESSIONTIME, this$INACTIVITYTIMEOUT)
    invisible(NULL)
}
BasicUserRoleFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BasicUserRoleFactory.jfields(this)
    invisible(this)
}
BasicUserRoleFactory.jnew_0 <- function() { this <- JR.newObject(BasicUserRoleFactory.jclass); BasicUserRoleFactory.jinit_0(this); this }

BasicUserRoleFactory.jm_getInstance_0 <- function() {
        return(BasicUserRoleFactory.jstatic_instance())
}



