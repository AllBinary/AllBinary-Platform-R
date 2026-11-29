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

UserEmailEventConfigurationView.jclass <- JR.newClass("UserEmailEventConfigurationView", function() JObject.jclass, function() list(DomNodeInterface.jclass),
    list(userEmailEventConfigurationInterface = NULL), FALSE)
UserEmailEventConfigurationView.jclinitDone <- FALSE
UserEmailEventConfigurationView.jclinit <- function() {
    if (!UserEmailEventConfigurationView.jclinitDone) {
        UserEmailEventConfigurationView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

UserEmailEventConfigurationView.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

UserEmailEventConfigurationView.jinit_1 <- function(this, jp1) {
    invisible(this)
}
UserEmailEventConfigurationView.jnew_1 <- function(jp1) { this <- JR.newObject(UserEmailEventConfigurationView.jclass); UserEmailEventConfigurationView.jinit_1(this, jp1); this }

UserEmailEventConfigurationView.jvm_toXmlNode_1 <- function(this, document) {
        userEmailEventConfigurationMapping <- UserEmailEventConfigurationMapping.jnew_1(JR.send(this, "jm_getUserEmailEventConfigurationInterface_0"))
        hashMap <- JR.send(userEmailEventConfigurationMapping, "jm_toHashMap_0")
        node <- ModDomHelper.jm_createNameValueNodes_3(document, UserEmailEventConfigurationData.jstatic_NAME(), hashMap)
        return(node)
}
JR.defineMethod(UserEmailEventConfigurationView.jclass, "jm_toXmlNode_1", UserEmailEventConfigurationView.jvm_toXmlNode_1)

UserEmailEventConfigurationView.jvm_getUserEmailEventConfigurationInterface_0 <- function(this) {
        return(this$userEmailEventConfigurationInterface)
}
JR.defineMethod(UserEmailEventConfigurationView.jclass, "jm_getUserEmailEventConfigurationInterface_0", UserEmailEventConfigurationView.jvm_getUserEmailEventConfigurationInterface_0)

UserEmailEventConfigurationView.jvm_setUserEmailEventConfigurationInterface_1 <- function(this, userEmailEventConfigurationInterface) {
        this$userEmailEventConfigurationInterface <- userEmailEventConfigurationInterface
}
JR.defineMethod(UserEmailEventConfigurationView.jclass, "jm_setUserEmailEventConfigurationInterface_1", UserEmailEventConfigurationView.jvm_setUserEmailEventConfigurationInterface_1)



