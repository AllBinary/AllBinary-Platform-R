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

StoreRoleFactory.jclass <- JR.newClass("StoreRoleFactory", function() JObject.jclass, function() list(),
    list(roles = NULL, subscriberRoles = NULL, wholesaleRoles = NULL), FALSE)
StoreRoleFactory.jcell_instance <- NULL
StoreRoleFactory.jclinitDone <- FALSE
StoreRoleFactory.jclinit <- function() {
    if (!StoreRoleFactory.jclinitDone) {
        StoreRoleFactory.jclinitDone <<- TRUE
        StoreRoleFactory.jcell_instance <<- StoreRoleFactory.jnew_0()
    }
    invisible(NULL)
}
StoreRoleFactory.jstatic_instance <- function() { StoreRoleFactory.jclinit(); StoreRoleFactory.jcell_instance }
StoreRoleFactory.jsetstatic_instance <- function(jvalue) { StoreRoleFactory.jclinit(); StoreRoleFactory.jcell_instance <<- jvalue; invisible(jvalue) }

StoreRoleFactory.jfields <- function(this) {
    this$roles <- BasicArrayListD.jnew_0()
    this$subscriberRoles <- BasicArrayListD.jnew_0()
    this$wholesaleRoles <- BasicArrayListD.jnew_0()
    invisible(NULL)
}

StoreRoleFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    StoreRoleFactory.jfields(this)
        basicUserRoleFactory <- BasicUserRoleFactory.jm_getInstance_0()
        JR.send(this$roles, "jm_add_1", JR.get(basicUserRoleFactory, "CUSTOMER"))
        JR.send(this$roles, "jm_add_1", JR.get(basicUserRoleFactory, "SUBSCRIBERCUSTOMER"))
        JR.send(this$roles, "jm_add_1", JR.get(basicUserRoleFactory, "WHOLESALECUSTOMER"))
        JR.send(this$subscriberRoles, "jm_add_1", JR.get(basicUserRoleFactory, "SUBSCRIBERCUSTOMER"))
        JR.send(this$wholesaleRoles, "jm_add_1", JR.get(basicUserRoleFactory, "WHOLESALECUSTOMER"))
    invisible(this)
}
StoreRoleFactory.jnew_0 <- function() { this <- JR.newObject(StoreRoleFactory.jclass); StoreRoleFactory.jinit_0(this); this }

StoreRoleFactory.jm_getInstance_0 <- function() {
        return(StoreRoleFactory.jstatic_instance())
}

StoreRoleFactory.jvm_getRoles_0 <- function(this) {
        return(this$roles)
}
JR.defineMethod(StoreRoleFactory.jclass, "jm_getRoles_0", StoreRoleFactory.jvm_getRoles_0)

StoreRoleFactory.jvm_getSubscriberRoles_0 <- function(this) {
        return(this$subscriberRoles)
}
JR.defineMethod(StoreRoleFactory.jclass, "jm_getSubscriberRoles_0", StoreRoleFactory.jvm_getSubscriberRoles_0)

StoreRoleFactory.jvm_getWholesaleRoles_0 <- function(this) {
        return(this$wholesaleRoles)
}
JR.defineMethod(StoreRoleFactory.jclass, "jm_getWholesaleRoles_0", StoreRoleFactory.jvm_getWholesaleRoles_0)



