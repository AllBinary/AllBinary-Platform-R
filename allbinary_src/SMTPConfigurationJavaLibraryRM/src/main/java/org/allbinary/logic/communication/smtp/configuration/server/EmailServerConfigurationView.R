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
# package org.allbinary.logic.communication.smtp.configuration.server

EmailServerConfigurationView.jclass <- JR.newClass("EmailServerConfigurationView", function() JObject.jclass, function() list(DomNodeInterface.jclass),
    list(emailServerConfigurationInterface = NULL), FALSE)
EmailServerConfigurationView.jclinitDone <- FALSE
EmailServerConfigurationView.jclinit <- function() {
    if (!EmailServerConfigurationView.jclinitDone) {
        EmailServerConfigurationView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

EmailServerConfigurationView.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

EmailServerConfigurationView.jinit_1 <- function(this, jp1) {
    invisible(this)
}
EmailServerConfigurationView.jnew_1 <- function(jp1) { this <- JR.newObject(EmailServerConfigurationView.jclass); EmailServerConfigurationView.jinit_1(this, jp1); this }

EmailServerConfigurationView.jvm_getEmailConfigurationInterface_0 <- function(this) {
        return(this$emailServerConfigurationInterface)
}
JR.defineMethod(EmailServerConfigurationView.jclass, "jm_getEmailConfigurationInterface_0", EmailServerConfigurationView.jvm_getEmailConfigurationInterface_0)

EmailServerConfigurationView.jvm_toXmlNode_1 <- function(this, document) {
        emailConfigurationMapping <- EmailServerConfigurationMapping.jnew_1(this$emailServerConfigurationInterface)
        hashMap <- JR.send(emailConfigurationMapping, "jm_toHashMap_0")
        node <- ModDomHelper.jm_createNodeWithValueNodes_3(document, EmailServerConfigurationData.jstatic_NAME(), hashMap)
        return(node)
}
JR.defineMethod(EmailServerConfigurationView.jclass, "jm_toXmlNode_1", EmailServerConfigurationView.jvm_toXmlNode_1)



