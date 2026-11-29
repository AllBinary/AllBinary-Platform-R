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

BasicUserRole.jclass <- JR.newClass("BasicUserRole", function() JObject.jclass, function() list(Serializable.jclass),
    list(m_int_RoleId = 0, role = NULL, displayValue = NULL, sessionTimeout = 0, sessionInactivityTimeout = 0), FALSE)
BasicUserRole.jclinitDone <- FALSE
BasicUserRole.jclinit <- function() {
    if (!BasicUserRole.jclinitDone) {
        BasicUserRole.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicUserRole.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

BasicUserRole.jinit_4 <- function(this, aRole, a_int_RoleId, aSessionTimeout, aSessionInactivityTimeout) {
        BasicUserRole.jinit_5(this, aRole, aRole, a_int_RoleId, aSessionTimeout, aSessionInactivityTimeout)
    invisible(this)
}
BasicUserRole.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(BasicUserRole.jclass); BasicUserRole.jinit_4(this, jp1, jp2, jp3, jp4); this }

BasicUserRole.jinit_5 <- function(this, aRole, aDisplayValue, a_int_RoleId, aSessionTimeout, aSessionInactivityTimeout) {
    JObject.jinit_0(this)
    BasicUserRole.jfields(this)
        this$m_int_RoleId <- a_int_RoleId
        this$role <- aRole
        this$displayValue <- aDisplayValue
        this$sessionTimeout <- aSessionTimeout
        this$sessionInactivityTimeout <- aSessionInactivityTimeout
        JR.send(JR.get(BasicUserRoles.jm_getInstance_0(), "roleVector"), "jm_add_1", this)
    invisible(this)
}
BasicUserRole.jnew_5 <- function(jp1, jp2, jp3, jp4, jp5) { this <- JR.newObject(BasicUserRole.jclass); BasicUserRole.jinit_5(this, jp1, jp2, jp3, jp4, jp5); this }

BasicUserRole.jvm_getRoleId_0 <- function(this) {
        return(this$m_int_RoleId)
}
JR.defineMethod(BasicUserRole.jclass, "jm_getRoleId_0", BasicUserRole.jvm_getRoleId_0)

BasicUserRole.jvm_getRole_0 <- function(this) {
        return(this$role)
}
JR.defineMethod(BasicUserRole.jclass, "jm_getRole_0", BasicUserRole.jvm_getRole_0)

BasicUserRole.jvm_getSessionTimeout_0 <- function(this) {
        return(this$sessionTimeout)
}
JR.defineMethod(BasicUserRole.jclass, "jm_getSessionTimeout_0", BasicUserRole.jvm_getSessionTimeout_0)

BasicUserRole.jvm_getSessionInactivityTimeout_0 <- function(this) {
        return(this$sessionInactivityTimeout)
}
JR.defineMethod(BasicUserRole.jclass, "jm_getSessionInactivityTimeout_0", BasicUserRole.jvm_getSessionInactivityTimeout_0)

BasicUserRole.jvm_equals_1 <- function(this, basicUserRole) {
        if (JR.send(this, "jm_getRoleId_0") == JR.send(basicUserRole, "jm_getRoleId_0")) {
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(BasicUserRole.jclass, "jm_equals_1", BasicUserRole.jvm_equals_1)

BasicUserRole.jvm_toString_0 <- function(this) {
        return(JR.send(this, "jm_getRole_0"))
}
JR.defineMethod(BasicUserRole.jclass, "jm_toString_0", BasicUserRole.jvm_toString_0)



