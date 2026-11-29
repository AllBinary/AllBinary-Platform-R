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
# package org.allbinary.business.user.modules.configuration

UserConfiguration.jclass <- JR.newClass("UserConfiguration", function() JObject.jclass, function() list(UserConfigurationInterface.jclass),
    list(userEmailConfigurationInterface = NULL, timeCreated = NULL, timeLastModified = NULL), FALSE)
UserConfiguration.jclinitDone <- FALSE
UserConfiguration.jclinit <- function() {
    if (!UserConfiguration.jclinitDone) {
        UserConfiguration.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

UserConfiguration.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

UserConfiguration.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    UserConfiguration.jfields(this)
        this$userEmailConfigurationInterface <- UserEmailConfiguration.jnew_0()
        this$timeCreated <- TimeCreated.jnew_1(0)
        this$timeLastModified <- TimeLastModified.jnew_1(0)
    invisible(this)
}
UserConfiguration.jnew_0 <- function() { this <- JR.newObject(UserConfiguration.jclass); UserConfiguration.jinit_0(this); this }

UserConfiguration.jinit_1 <- function(this, hashMap) {
    JObject.jinit_0(this)
    UserConfiguration.jfields(this)
        this$userEmailConfigurationInterface <- UserEmailConfiguration.jnew_1(hashMap)
        this$timeCreated <- TimeCreated.jnew_1(JR.send(hashMap, "jm_get_1", JR.get(EntryData.jm_getInstance_0(), "TIMECREATED")))
        this$timeLastModified <- TimeLastModified.jnew_1(JR.send(hashMap, "jm_get_1", JR.get(EntryData.jm_getInstance_0(), "LASTMODIFIED")))
    invisible(this)
}
UserConfiguration.jnew_1 <- function(jp1) { this <- JR.newObject(UserConfiguration.jclass); UserConfiguration.jinit_1(this, jp1); this }

UserConfiguration.jvm_getUserEmailConfigurationInterface_0 <- function(this) {
        return(this$userEmailConfigurationInterface)
}
JR.defineMethod(UserConfiguration.jclass, "jm_getUserEmailConfigurationInterface_0", UserConfiguration.jvm_getUserEmailConfigurationInterface_0)

UserConfiguration.jvm_setUserEmailConfigurationInterface_1 <- function(this, userEmailConfigurationInterface) {
        this$userEmailConfigurationInterface <- userEmailConfigurationInterface
}
JR.defineMethod(UserConfiguration.jclass, "jm_setUserEmailConfigurationInterface_1", UserConfiguration.jvm_setUserEmailConfigurationInterface_1)

UserConfiguration.jvm_getTimeCreated_0 <- function(this) {
        return(this$timeCreated)
}
JR.defineMethod(UserConfiguration.jclass, "jm_getTimeCreated_0", UserConfiguration.jvm_getTimeCreated_0)

UserConfiguration.jvm_getTimeLastModified_0 <- function(this) {
        return(this$timeLastModified)
}
JR.defineMethod(UserConfiguration.jclass, "jm_getTimeLastModified_0", UserConfiguration.jvm_getTimeLastModified_0)

UserConfiguration.jvm_setTimeCreated_1 <- function(this, timeCreated) {
        this$timeCreated <- timeCreated
}
JR.defineMethod(UserConfiguration.jclass, "jm_setTimeCreated_1", UserConfiguration.jvm_setTimeCreated_1)

UserConfiguration.jvm_setTimeLastModified_1 <- function(this, timeLastModified) {
        this$timeLastModified <- timeLastModified
}
JR.defineMethod(UserConfiguration.jclass, "jm_setTimeLastModified_1", UserConfiguration.jvm_setTimeLastModified_1)



