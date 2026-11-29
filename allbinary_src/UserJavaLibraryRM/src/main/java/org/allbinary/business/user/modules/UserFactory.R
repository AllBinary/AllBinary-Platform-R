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
# package org.allbinary.business.user.modules

UserFactory.jclass <- JR.newClass("UserFactory", function() JObject.jclass, function() list(UserFactoryInterface.jclass),
    list(), FALSE)
UserFactory.jclinitDone <- FALSE
UserFactory.jclinit <- function() {
    if (!UserFactory.jclinitDone) {
        UserFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

UserFactory.jfields <- function(this) {
    invisible(NULL)
}

UserFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    UserFactory.jfields(this)
    invisible(this)
}
UserFactory.jnew_0 <- function() { this <- JR.newObject(UserFactory.jclass); UserFactory.jinit_0(this); this }

UserFactory.jvm_getInstance_1 <- function(this, hashMap) {
        return(User.jnew_1(hashMap))
}
JR.defineMethod(UserFactory.jclass, "jm_getInstance_1", UserFactory.jvm_getInstance_1)



