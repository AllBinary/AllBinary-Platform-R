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
# package org.allbinary.business.user.modules.admin

AdminUserFactory.jclass <- JR.newClass("AdminUserFactory", function() JObject.jclass, function() list(UserFactoryInterface.jclass),
    list(), FALSE)
AdminUserFactory.jclinitDone <- FALSE
AdminUserFactory.jclinit <- function() {
    if (!AdminUserFactory.jclinitDone) {
        AdminUserFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AdminUserFactory.jfields <- function(this) {
    invisible(NULL)
}

AdminUserFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AdminUserFactory.jfields(this)
    invisible(this)
}
AdminUserFactory.jnew_0 <- function() { this <- JR.newObject(AdminUserFactory.jclass); AdminUserFactory.jinit_0(this); this }

AdminUserFactory.jvm_getInstance_0 <- function(this) {
        return(AdminUser.jnew_0())
}
JR.defineMethod(AdminUserFactory.jclass, "jm_getInstance_0", AdminUserFactory.jvm_getInstance_0)

AdminUserFactory.jvm_getInstance_1 <- function(this, hashMap) {
        return(AdminUser.jnew_1(hashMap))
}
JR.defineMethod(AdminUserFactory.jclass, "jm_getInstance_1", AdminUserFactory.jvm_getInstance_1)



