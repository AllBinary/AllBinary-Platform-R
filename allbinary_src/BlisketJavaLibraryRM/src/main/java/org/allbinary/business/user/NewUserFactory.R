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

NewUserFactory.jclass <- JR.newClass("NewUserFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
NewUserFactory.jclinitDone <- FALSE
NewUserFactory.jclinit <- function() {
    if (!NewUserFactory.jclinitDone) {
        NewUserFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

NewUserFactory.jfields <- function(this) {
    invisible(NULL)
}

NewUserFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    NewUserFactory.jfields(this)
    invisible(this)
}
NewUserFactory.jnew_0 <- function() { this <- JR.newObject(NewUserFactory.jclass); NewUserFactory.jinit_0(this); this }

NewUserFactory.jm_getInstance_0 <- function() {
        return(User.jnew_0())
}

NewUserFactory.jm_getInstance_1 <- function(transformInfoInterface) {
        httpTransformInfoInterface <- transformInfoInterface
        httpServletRequest <- JR.send(JR.send(httpTransformInfoInterface, "jm_getPageContext_0"), "jm_getRequest_0")
        hashMap <- JR.send(RequestParams.jnew_1(httpServletRequest), "jm_toHashMap_0")
        role <- JR.send(JR.send(httpTransformInfoInterface, "jm_getPropertiesHashMap_0"), "jm_get_1", JR.toString(UserRoleData.jstatic_NAME()))
        JR.send(hashMap, "jm_put_2", JR.toString(UserRoleData.jstatic_NAME()), role)
        return(CreateUserFactory.jm_getInstance_1(hashMap))
}

NewUserFactory.jm_getInstance_2 <- function(httpServletRequest, propertiesHashMap) {
        if (!is.null(propertiesHashMap)) {
            requestHashMap <- JR.send(RequestParams.jnew_1(httpServletRequest), "jm_toHashMap_0")
            roleString <- JR.send(propertiesHashMap, "jm_get_1", JR.toString(UserRoleData.jstatic_NAME()))
            JR.send(requestHashMap, "jm_put_2", JR.toString(UserRoleData.jstatic_NAME()), roleString)
            return(CreateUserFactory.jm_getInstance_1(requestHashMap))
        } else {
            JR.throw(Exception.jnew_1("Null HashMap"))
        }
}



