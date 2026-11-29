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

UserRoleData.jclass <- JR.newClass("UserRoleData", function() JObject.jclass, function() list(),
    list(), FALSE)
UserRoleData.jcell_NAME <- NULL
UserRoleData.jclinitDone <- FALSE
UserRoleData.jclinit <- function() {
    if (!UserRoleData.jclinitDone) {
        UserRoleData.jclinitDone <<- TRUE
        UserRoleData.jcell_NAME <<- "ROLE"
    }
    invisible(NULL)
}
UserRoleData.jstatic_NAME <- function() { UserRoleData.jclinit(); UserRoleData.jcell_NAME }
UserRoleData.jsetstatic_NAME <- function(jvalue) { UserRoleData.jclinit(); UserRoleData.jcell_NAME <<- jvalue; invisible(jvalue) }

UserRoleData.jfields <- function(this) {
    invisible(NULL)
}

UserRoleData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    UserRoleData.jfields(this)
    invisible(this)
}
UserRoleData.jnew_0 <- function() { this <- JR.newObject(UserRoleData.jclass); UserRoleData.jinit_0(this); this }



