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

UserRoleFactory.jclass <- JR.newClass("UserRoleFactory", function() JObject.jclass, function() list(),
    list(basicUserRoleFactory = NULL, INSTALLER = NULL, ADMINISTRATOR = NULL, CUSTOMER = NULL, SUBSCRIBERCUSTOMER = NULL, WHOLESALECUSTOMER = NULL, STOREMANAGER = NULL, PRODUCTMANAGER = NULL, CUSTOMERMANAGER = NULL, PAYMENTMANAGER = NULL, ORDERMANAGER = NULL, WEBMANAGER = NULL, REVIEWER = NULL, SHIPPING = NULL, ADJUSTER = NULL, WORKFLOWEDITOR = NULL, WIZARD = NULL, VIEWEDITOR = NULL), FALSE)
UserRoleFactory.jcell_instance <- NULL
UserRoleFactory.jclinitDone <- FALSE
UserRoleFactory.jclinit <- function() {
    if (!UserRoleFactory.jclinitDone) {
        UserRoleFactory.jclinitDone <<- TRUE
        UserRoleFactory.jcell_instance <<- UserRoleFactory.jnew_0()
    }
    invisible(NULL)
}
UserRoleFactory.jstatic_instance <- function() { UserRoleFactory.jclinit(); UserRoleFactory.jcell_instance }
UserRoleFactory.jsetstatic_instance <- function(jvalue) { UserRoleFactory.jclinit(); UserRoleFactory.jcell_instance <<- jvalue; invisible(jvalue) }

UserRoleFactory.jfields <- function(this) {
    this$basicUserRoleFactory <- BasicUserRoleFactory.jm_getInstance_0()
    this$INSTALLER <- UserRoleB.jnew_2(JR.get(this$basicUserRoleFactory, "INSTALLER"), NULL)
    this$ADMINISTRATOR <- UserRoleB.jnew_2(JR.get(this$basicUserRoleFactory, "ADMINISTRATOR"), AdminUserFactory.jnew_0())
    this$CUSTOMER <- UserRoleB.jnew_2(JR.get(this$basicUserRoleFactory, "CUSTOMER"), UserFactory.jnew_0())
    this$SUBSCRIBERCUSTOMER <- UserRoleB.jnew_2(JR.get(this$basicUserRoleFactory, "SUBSCRIBERCUSTOMER"), SubscriberUserFactory.jnew_0())
    this$WHOLESALECUSTOMER <- UserRoleB.jnew_2(JR.get(this$basicUserRoleFactory, "WHOLESALECUSTOMER"), WholesaleUserFactory.jnew_0())
    this$STOREMANAGER <- UserRoleB.jnew_2(JR.get(this$basicUserRoleFactory, "STOREMANAGER"), StoreAdminUserFactory.jnew_0())
    this$PRODUCTMANAGER <- UserRoleB.jnew_2(JR.get(this$basicUserRoleFactory, "PRODUCTMANAGER"), ProductStoreAdminUserFactory.jnew_0())
    this$CUSTOMERMANAGER <- UserRoleB.jnew_2(JR.get(this$basicUserRoleFactory, "CUSTOMERMANAGER"), CustomerStoreAdminUserFactory.jnew_0())
    this$PAYMENTMANAGER <- UserRoleB.jnew_2(JR.get(this$basicUserRoleFactory, "PAYMENTMANAGER"), PaymentStoreAdminUserFactory.jnew_0())
    this$ORDERMANAGER <- UserRoleB.jnew_2(JR.get(this$basicUserRoleFactory, "ORDERMANAGER"), OrderStoreAdminUserFactory.jnew_0())
    this$WEBMANAGER <- UserRoleB.jnew_2(JR.get(this$basicUserRoleFactory, "WEBMANAGER"), WebStoreAdminUserFactory.jnew_0())
    this$REVIEWER <- UserRoleB.jnew_2(JR.get(this$basicUserRoleFactory, "REVIEWER"), ReviewOrderStoreAdminUserFactory.jnew_0())
    this$SHIPPING <- UserRoleB.jnew_2(JR.get(this$basicUserRoleFactory, "SHIPPING"), ShipOrderStoreAdminUserFactory.jnew_0())
    this$ADJUSTER <- UserRoleB.jnew_2(JR.get(this$basicUserRoleFactory, "ADJUSTER"), AdjustOrderStoreAdminUserFactory.jnew_0())
    this$WORKFLOWEDITOR <- UserRoleB.jnew_2(JR.get(this$basicUserRoleFactory, "WORKFLOWEDITOR"), WorkflowEditorWebStoreAdminUserFactory.jnew_0())
    this$WIZARD <- UserRoleB.jnew_2(JR.get(this$basicUserRoleFactory, "WIZARD"), WizardWebStoreAdminUserFactory.jnew_0())
    this$VIEWEDITOR <- UserRoleB.jnew_2(JR.get(this$basicUserRoleFactory, "VIEWEDITOR"), ViewEditorWebStoreAdminUserFactory.jnew_0())
    invisible(NULL)
}
UserRoleFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    UserRoleFactory.jfields(this)
    invisible(this)
}
UserRoleFactory.jnew_0 <- function() { this <- JR.newObject(UserRoleFactory.jclass); UserRoleFactory.jinit_0(this); this }

UserRoleFactory.jm_getInstance_0 <- function() {
        return(UserRoleFactory.jstatic_instance())
}



