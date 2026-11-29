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
# package org.allbinary.business.init.db

UserDbInitInfo.jclass <- JR.newClass("UserDbInitInfo", function() DbInitInfo.jclass, function() list(),
    list(), FALSE)
UserDbInitInfo.jclinitDone <- FALSE
UserDbInitInfo.jclinit <- function() {
    if (!UserDbInitInfo.jclinitDone) {
        UserDbInitInfo.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

UserDbInitInfo.jfields <- function(this) {
    invisible(NULL)
}

UserDbInitInfo.jinit_0 <- function(this) {
        DbInitInfo.jinit_2(this, NULL, FALSE)
        UserDbInitInfo.jfields(this)
    invisible(this)
}
UserDbInitInfo.jnew_0 <- function() { this <- JR.newObject(UserDbInitInfo.jclass); UserDbInitInfo.jinit_0(this); this }

UserDbInitInfo.jinit_1 <- function(this, read) {
        DbInitInfo.jinit_2(this, NULL, FALSE)
        UserDbInitInfo.jfields(this)
    invisible(this)
}
UserDbInitInfo.jnew_1 <- function(jp1) { this <- JR.newObject(UserDbInitInfo.jclass); UserDbInitInfo.jinit_1(this, jp1); this }



