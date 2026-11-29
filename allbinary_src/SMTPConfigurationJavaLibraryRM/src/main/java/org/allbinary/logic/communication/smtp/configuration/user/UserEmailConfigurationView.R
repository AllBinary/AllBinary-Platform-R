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

UserEmailConfigurationView.jclass <- JR.newClass("UserEmailConfigurationView", function() JObject.jclass, function() list(DomNodeInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL, userEmailConfigurationInterface = NULL), FALSE)
UserEmailConfigurationView.jclinitDone <- FALSE
UserEmailConfigurationView.jclinit <- function() {
    if (!UserEmailConfigurationView.jclinitDone) {
        UserEmailConfigurationView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

UserEmailConfigurationView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

UserEmailConfigurationView.jinit_1 <- function(this, jp1) {
    invisible(this)
}
UserEmailConfigurationView.jnew_1 <- function(jp1) { this <- JR.newObject(UserEmailConfigurationView.jclass); UserEmailConfigurationView.jinit_1(this, jp1); this }

UserEmailConfigurationView.jvm_getEmailConfigurationInterface_0 <- function(this) {
        return(this$userEmailConfigurationInterface)
}
JR.defineMethod(UserEmailConfigurationView.jclass, "jm_getEmailConfigurationInterface_0", UserEmailConfigurationView.jvm_getEmailConfigurationInterface_0)

UserEmailConfigurationView.jvm_toXmlNode_1 <- function(this, document) {
        emailConfigurationMapping <- UserEmailConfigurationMapping.jnew_1(this$userEmailConfigurationInterface)
        hashMap <- JR.send(emailConfigurationMapping, "jm_toHashMap_0")
        node <- ModDomHelper.jm_createNameValueNodes_3(document, UserEmailConfigurationData.jstatic_NAME(), hashMap)
        userEmailConfigurationInterface <- JR.send(this, "jm_getEmailConfigurationInterface_0")
        userEmailEventsConfigurationInterface <- JR.send(userEmailConfigurationInterface, "jm_getUserEmailEventsConfigurationInterface_0")
        userEmailEventsConfigurationView <- UserEmailEventsConfigurationView.jnew_1(userEmailEventsConfigurationInterface)
        JR.send(node, "jm_appendChild_1", JR.send(userEmailEventsConfigurationView, "jm_toXmlNode_1", document))
        return(node)
}
JR.defineMethod(UserEmailConfigurationView.jclass, "jm_toXmlNode_1", UserEmailConfigurationView.jvm_toXmlNode_1)



