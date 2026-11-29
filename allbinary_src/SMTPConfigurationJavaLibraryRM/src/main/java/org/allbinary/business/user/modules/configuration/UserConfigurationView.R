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

UserConfigurationView.jclass <- JR.newClass("UserConfigurationView", function() JObject.jclass, function() list(DomNodeInterface.jclass),
    list(userConfigurationInterface = NULL), FALSE)
UserConfigurationView.jclinitDone <- FALSE
UserConfigurationView.jclinit <- function() {
    if (!UserConfigurationView.jclinitDone) {
        UserConfigurationView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

UserConfigurationView.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

UserConfigurationView.jinit_1 <- function(this, jp1) {
    invisible(this)
}
UserConfigurationView.jnew_1 <- function(jp1) { this <- JR.newObject(UserConfigurationView.jclass); UserConfigurationView.jinit_1(this, jp1); this }

UserConfigurationView.jvm_getUserConfigurationInterface_0 <- function(this) {
        return(this$userConfigurationInterface)
}
JR.defineMethod(UserConfigurationView.jclass, "jm_getUserConfigurationInterface_0", UserConfigurationView.jvm_getUserConfigurationInterface_0)

UserConfigurationView.jvm_toXmlNode_1 <- function(this, document) {
        node <- JR.send(document, "jm_createElement_1", UserConfigurationData.jstatic_NAME())
        userEmailConfigurationView <- UserEmailConfigurationView.jnew_1(JR.send(this$userConfigurationInterface, "jm_getUserEmailConfigurationInterface_0"))
        JR.send(node, "jm_appendChild_1", JR.send(userEmailConfigurationView, "jm_toXmlNode_1", document))
        timeCreatedView <- TimeCreatedView.jnew_1(JR.send(this$userConfigurationInterface, "jm_getTimeCreated_0"))
        JR.send(node, "jm_appendChild_1", JR.send(timeCreatedView, "jm_toXmlNode_1", document))
        timeLastModifiedView <- TimeLastModifiedView.jnew_1(JR.send(this$userConfigurationInterface, "jm_getTimeLastModified_0"))
        JR.send(node, "jm_appendChild_1", JR.send(timeLastModifiedView, "jm_toXmlNode_1", document))
        return(node)
}
JR.defineMethod(UserConfigurationView.jclass, "jm_toXmlNode_1", UserConfigurationView.jvm_toXmlNode_1)



