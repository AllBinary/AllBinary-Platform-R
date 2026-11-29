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

UserEmailEventConfigurationMapping.jclass <- JR.newClass("UserEmailEventConfigurationMapping", function() JObject.jclass, function() list(TableMappingInterface.jclass),
    list(userEmailEventConfigurationInterface = NULL), FALSE)
UserEmailEventConfigurationMapping.jclinitDone <- FALSE
UserEmailEventConfigurationMapping.jclinit <- function() {
    if (!UserEmailEventConfigurationMapping.jclinitDone) {
        UserEmailEventConfigurationMapping.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

UserEmailEventConfigurationMapping.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

UserEmailEventConfigurationMapping.jinit_1 <- function(this, userEmailEventConfigurationInterface) {
    JObject.jinit_0(this)
    UserEmailEventConfigurationMapping.jfields(this)
        this$userEmailEventConfigurationInterface <- userEmailEventConfigurationInterface
    invisible(this)
}
UserEmailEventConfigurationMapping.jnew_1 <- function(jp1) { this <- JR.newObject(UserEmailEventConfigurationMapping.jclass); UserEmailEventConfigurationMapping.jinit_1(this, jp1); this }

UserEmailEventConfigurationMapping.jvm_toHashMap_0 <- function(this) {
        hashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(hashMap, "jm_put_2", UserEmailEventConfigurationData.jstatic_NAME(), JR.send(this$userEmailEventConfigurationInterface, "jm_getName_0"))
        JR.send(hashMap, "jm_put_2", UserEmailEventConfigurationData.jstatic_LISTENER_CLASSPATH(), JR.send(this$userEmailEventConfigurationInterface, "jm_getEventListenerClassPath_0"))
        return(hashMap)
}
JR.defineMethod(UserEmailEventConfigurationMapping.jclass, "jm_toHashMap_0", UserEmailEventConfigurationMapping.jvm_toHashMap_0)

UserEmailEventConfigurationMapping.jvm_getKey_0 <- function(this) {
        return(UserEmailEventConfigurationData.jstatic_NAME())
}
JR.defineMethod(UserEmailEventConfigurationMapping.jclass, "jm_getKey_0", UserEmailEventConfigurationMapping.jvm_getKey_0)

UserEmailEventConfigurationMapping.jvm_toVector_0 <- function(this) {
        vector <- BasicArrayListD.jnew_0()
        JR.send(vector, "jm_add_1", JR.send(this$userEmailEventConfigurationInterface, "jm_getName_0"))
        JR.send(vector, "jm_add_1", JR.send(this$userEmailEventConfigurationInterface, "jm_getEventListenerClassPath_0"))
        return(vector)
}
JR.defineMethod(UserEmailEventConfigurationMapping.jclass, "jm_toVector_0", UserEmailEventConfigurationMapping.jvm_toVector_0)



