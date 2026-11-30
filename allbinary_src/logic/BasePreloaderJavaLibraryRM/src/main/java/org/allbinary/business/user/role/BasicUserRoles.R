# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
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

BasicUserRoles.jclass <- JR.newClass("BasicUserRoles", function() JObject.jclass, function() list(),
    list(roleVector = NULL), FALSE)
BasicUserRoles.jcell_instance <- NULL
BasicUserRoles.jclinitDone <- FALSE
BasicUserRoles.jclinit <- function() {
    if (!BasicUserRoles.jclinitDone) {
        BasicUserRoles.jclinitDone <<- TRUE
        BasicUserRoles.jcell_instance <<- BasicUserRoles.jnew_0()
    }
    invisible(NULL)
}
BasicUserRoles.jstatic_instance <- function() { BasicUserRoles.jclinit(); BasicUserRoles.jcell_instance }
BasicUserRoles.jsetstatic_instance <- function(jvalue) { BasicUserRoles.jclinit(); BasicUserRoles.jcell_instance <<- jvalue; invisible(jvalue) }

BasicUserRoles.jfields <- function(this) {
    this$roleVector <- BasicArrayListD.jnew_0()
    invisible(NULL)
}
BasicUserRoles.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BasicUserRoles.jfields(this)
    invisible(this)
}
BasicUserRoles.jnew_0 <- function() { this <- JR.newObject(BasicUserRoles.jclass); BasicUserRoles.jinit_0(this); this }

BasicUserRoles.jm_getInstance_0 <- function() {
        return(BasicUserRoles.jstatic_instance())
}

BasicUserRoles.jvm_getRole_1 <- function(this, role) {
        roleVector <- JR.send(this, "jm_getAll_0")
        size <- JR.send(roleVector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            userRole <- JR.send(roleVector, "jm_get_1", index)
            if (JR.same(JR.compareTo(role, JR.toString(userRole)), 0)) {
                return(userRole)
            }
                index <- JR.i32(index + 1)
            }
        }
        JR.throw(Exception.jnew_1("Unable to get role - Unknown Role"))
}
JR.defineMethod(BasicUserRoles.jclass, "jm_getRole_1", BasicUserRoles.jvm_getRole_1)

BasicUserRoles.jvm_getAll_0 <- function(this) {
        return(this$roleVector)
}
JR.defineMethod(BasicUserRoles.jclass, "jm_getAll_0", BasicUserRoles.jvm_getAll_0)



