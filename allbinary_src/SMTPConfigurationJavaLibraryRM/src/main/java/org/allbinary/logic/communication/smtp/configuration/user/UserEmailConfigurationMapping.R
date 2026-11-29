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
# package org.allbinary.logic.communication.smtp.configuration.user

UserEmailConfigurationMapping.jclass <- JR.newClass("UserEmailConfigurationMapping", function() JObject.jclass, function() list(TableMappingInterface.jclass),
    list(userEmailConfigurationInterface = NULL), FALSE)
UserEmailConfigurationMapping.jclinitDone <- FALSE
UserEmailConfigurationMapping.jclinit <- function() {
    if (!UserEmailConfigurationMapping.jclinitDone) {
        UserEmailConfigurationMapping.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

UserEmailConfigurationMapping.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

UserEmailConfigurationMapping.jinit_1 <- function(this, userEmailConfigurationInterface) {
    JObject.jinit_0(this)
    UserEmailConfigurationMapping.jfields(this)
        this$userEmailConfigurationInterface <- userEmailConfigurationInterface
    invisible(this)
}
UserEmailConfigurationMapping.jnew_1 <- function(jp1) { this <- JR.newObject(UserEmailConfigurationMapping.jclass); UserEmailConfigurationMapping.jinit_1(this, jp1); this }

UserEmailConfigurationMapping.jvm_toHashMap_0 <- function(this) {
        hashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        return(hashMap)
}
JR.defineMethod(UserEmailConfigurationMapping.jclass, "jm_toHashMap_0", UserEmailConfigurationMapping.jvm_toHashMap_0)

UserEmailConfigurationMapping.jvm_getKey_0 <- function(this) {
        return(UserEmailConfigurationData.jstatic_NAME())
}
JR.defineMethod(UserEmailConfigurationMapping.jclass, "jm_getKey_0", UserEmailConfigurationMapping.jvm_getKey_0)

UserEmailConfigurationMapping.jvm_toVector_0 <- function(this) {
        vector <- BasicArrayListD.jnew_0()
        return(vector)
}
JR.defineMethod(UserEmailConfigurationMapping.jclass, "jm_toVector_0", UserEmailConfigurationMapping.jvm_toVector_0)



