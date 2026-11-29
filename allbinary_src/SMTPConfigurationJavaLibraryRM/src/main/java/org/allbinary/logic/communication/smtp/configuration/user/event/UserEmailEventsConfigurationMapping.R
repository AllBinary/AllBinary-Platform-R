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
# package org.allbinary.logic.communication.smtp.configuration.user.event

UserEmailEventsConfigurationMapping.jclass <- JR.newClass("UserEmailEventsConfigurationMapping", function() JObject.jclass, function() list(TableMappingInterface.jclass),
    list(userEmailEventsConfigurationInterface = NULL), FALSE)
UserEmailEventsConfigurationMapping.jclinitDone <- FALSE
UserEmailEventsConfigurationMapping.jclinit <- function() {
    if (!UserEmailEventsConfigurationMapping.jclinitDone) {
        UserEmailEventsConfigurationMapping.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

UserEmailEventsConfigurationMapping.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

UserEmailEventsConfigurationMapping.jinit_1 <- function(this, userEmailEventsConfigurationInterface) {
    JObject.jinit_0(this)
    UserEmailEventsConfigurationMapping.jfields(this)
        this$userEmailEventsConfigurationInterface <- userEmailEventsConfigurationInterface
    invisible(this)
}
UserEmailEventsConfigurationMapping.jnew_1 <- function(jp1) { this <- JR.newObject(UserEmailEventsConfigurationMapping.jclass); UserEmailEventsConfigurationMapping.jinit_1(this, jp1); this }

UserEmailEventsConfigurationMapping.jvm_toHashMap_0 <- function(this) {
        hashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        return(hashMap)
}
JR.defineMethod(UserEmailEventsConfigurationMapping.jclass, "jm_toHashMap_0", UserEmailEventsConfigurationMapping.jvm_toHashMap_0)

UserEmailEventsConfigurationMapping.jvm_getKey_0 <- function(this) {
        return(UserEmailEventsConfigurationData.jstatic_NAME())
}
JR.defineMethod(UserEmailEventsConfigurationMapping.jclass, "jm_getKey_0", UserEmailEventsConfigurationMapping.jvm_getKey_0)

UserEmailEventsConfigurationMapping.jvm_toVector_0 <- function(this) {
        vector <- BasicArrayListD.jnew_0()
        return(vector)
}
JR.defineMethod(UserEmailEventsConfigurationMapping.jclass, "jm_toVector_0", UserEmailEventsConfigurationMapping.jvm_toVector_0)



