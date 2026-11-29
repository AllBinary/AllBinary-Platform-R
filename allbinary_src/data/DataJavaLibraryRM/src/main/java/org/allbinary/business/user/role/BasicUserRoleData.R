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

BasicUserRoleData.jclass <- JR.newClass("BasicUserRoleData", function() JObject.jclass, function() list(),
    list(), FALSE)
BasicUserRoleData.jcell_NAME <- NULL
BasicUserRoleData.jclinitDone <- FALSE
BasicUserRoleData.jclinit <- function() {
    if (!BasicUserRoleData.jclinitDone) {
        BasicUserRoleData.jclinitDone <<- TRUE
        BasicUserRoleData.jcell_NAME <<- "BASIC_USER_ROLE_NAME"
    }
    invisible(NULL)
}
BasicUserRoleData.jstatic_NAME <- function() { BasicUserRoleData.jclinit(); BasicUserRoleData.jcell_NAME }
BasicUserRoleData.jsetstatic_NAME <- function(jvalue) { BasicUserRoleData.jclinit(); BasicUserRoleData.jcell_NAME <<- jvalue; invisible(jvalue) }

BasicUserRoleData.jfields <- function(this) {
    invisible(NULL)
}

BasicUserRoleData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BasicUserRoleData.jfields(this)
    invisible(this)
}
BasicUserRoleData.jnew_0 <- function() { this <- JR.newObject(BasicUserRoleData.jclass); BasicUserRoleData.jinit_0(this); this }



