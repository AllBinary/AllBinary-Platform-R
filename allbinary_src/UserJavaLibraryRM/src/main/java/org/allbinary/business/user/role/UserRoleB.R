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

UserRoleB.jclass <- JR.newClass("UserRoleB", function() UserRole.jclass, function() list(),
    list(), FALSE)
UserRoleB.jcell_roleVector <- NULL
UserRoleB.jclinitDone <- FALSE
UserRoleB.jclinit <- function() {
    if (!UserRoleB.jclinitDone) {
        UserRoleB.jclinitDone <<- TRUE
        UserRoleB.jcell_roleVector <<- BasicArrayListD.jnew_0()
    }
    invisible(NULL)
}
UserRoleB.jstatic_roleVector <- function() { UserRoleB.jclinit(); UserRoleB.jcell_roleVector }
UserRoleB.jsetstatic_roleVector <- function(jvalue) { UserRoleB.jclinit(); UserRoleB.jcell_roleVector <<- jvalue; invisible(jvalue) }

UserRoleB.jfields <- function(this) {
    invisible(NULL)
}

UserRoleB.jinit_2 <- function(this, aBasicUserRole, aUserFactoryInterface) {
        UserRole.jinit_2(this, aBasicUserRole, aUserFactoryInterface)
        UserRoleB.jfields(this)
        JR.send(UserRoleB.jstatic_roleVector(), "jm_add_1", this)
    invisible(this)
}
UserRoleB.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(UserRoleB.jclass); UserRoleB.jinit_2(this, jp1, jp2); this }

UserRoleB.jm_getRole_1 <- function(role) {
        UserRoleFactory.jm_getInstance_0()
        if (!JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isEmpty_1", role)) {
            roleVector <- UserRoleB.jm_getAll_0()
            size <- JR.send(roleVector, "jm_size_0")
            {
                index <- 0
                while (index < size) {
                userRole <- JR.send(roleVector, "jm_get_1", index)
                if (JR.compareTo(role, JR.toString(userRole)) == 0) {
                    return(userRole)
                }
                    index <- JR.i32(index + 1)
                }
            }
        }
        JR.throw(Exception.jnew_1(JR.concat("Unable to get role - Unknown Role = ", JR.str(role))))
}

UserRoleB.jm_getAll_0 <- function() {
        UserRoleFactory.jm_getInstance_0()
        return(UserRoleB.jstatic_roleVector())
}



