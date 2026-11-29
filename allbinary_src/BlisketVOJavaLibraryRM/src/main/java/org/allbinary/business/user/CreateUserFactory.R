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
# package org.allbinary.business.user

CreateUserFactory.jclass <- JR.newClass("CreateUserFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
CreateUserFactory.jclinitDone <- FALSE
CreateUserFactory.jclinit <- function() {
    if (!CreateUserFactory.jclinitDone) {
        CreateUserFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CreateUserFactory.jfields <- function(this) {
    invisible(NULL)
}

CreateUserFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CreateUserFactory.jfields(this)
    invisible(this)
}
CreateUserFactory.jnew_0 <- function() { this <- JR.newObject(CreateUserFactory.jclass); CreateUserFactory.jinit_0(this); this }

CreateUserFactory.jm_getInstance_1 <- function(hashMap) {
        if (!is.null(hashMap)) {
            roleString <- JR.send(hashMap, "jm_get_1", JR.toString(UserRoleData.jstatic_NAME()))
            if (!JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isEmpty_1", roleString)) {
                role <- UserRoleB.jm_getRole_1(roleString)
                return(JR.send(JR.send(role, "jm_getUserFactory_0"), "jm_getInstance_1", hashMap))
            } else {
                JR.throw(Exception.jnew_1("No Role Specified"))
            }
        } else {
            JR.throw(Exception.jnew_1("Null HashMap"))
        }
}



