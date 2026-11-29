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

UserRole.jclass <- JR.newClass("UserRole", function() JObject.jclass, function() list(Serializable.jclass),
    list(basicUserRole = NULL, userFactoryInterface = NULL), FALSE)
UserRole.jclinitDone <- FALSE
UserRole.jclinit <- function() {
    if (!UserRole.jclinitDone) {
        UserRole.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

UserRole.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

UserRole.jinit_2 <- function(this, aBasicUserRole, aUserFactoryInterface) {
    JObject.jinit_0(this)
    UserRole.jfields(this)
        this$basicUserRole <- aBasicUserRole
        this$userFactoryInterface <- aUserFactoryInterface
    invisible(this)
}
UserRole.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(UserRole.jclass); UserRole.jinit_2(this, jp1, jp2); this }

UserRole.jvm_toString_0 <- function(this) {
        return(JR.toString(this$basicUserRole))
}
JR.defineMethod(UserRole.jclass, "jm_toString_0", UserRole.jvm_toString_0)

UserRole.jvm_getBasicUserRole_0 <- function(this) {
        return(this$basicUserRole)
}
JR.defineMethod(UserRole.jclass, "jm_getBasicUserRole_0", UserRole.jvm_getBasicUserRole_0)

UserRole.jvm_getUserFactory_0 <- function(this) {
        return(this$userFactoryInterface)
}
JR.defineMethod(UserRole.jclass, "jm_getUserFactory_0", UserRole.jvm_getUserFactory_0)

UserRole.jvm_getSessionTimeout_0 <- function(this) {
        return(JR.send(this$basicUserRole, "jm_getSessionTimeout_0"))
}
JR.defineMethod(UserRole.jclass, "jm_getSessionTimeout_0", UserRole.jvm_getSessionTimeout_0)

UserRole.jvm_getSessionInactivityTimeout_0 <- function(this) {
        return(JR.send(this$basicUserRole, "jm_getSessionInactivityTimeout_0"))
}
JR.defineMethod(UserRole.jclass, "jm_getSessionInactivityTimeout_0", UserRole.jvm_getSessionInactivityTimeout_0)



