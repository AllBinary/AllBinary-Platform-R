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

UserConfigurationDomDocumentMapping.jclass <- JR.newClass("UserConfigurationDomDocumentMapping", function() JObject.jclass, function() list(DomDocumentMappingInterface.jclass),
    list(userConfigurationInterface = NULL), FALSE)
UserConfigurationDomDocumentMapping.jclinitDone <- FALSE
UserConfigurationDomDocumentMapping.jclinit <- function() {
    if (!UserConfigurationDomDocumentMapping.jclinitDone) {
        UserConfigurationDomDocumentMapping.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

UserConfigurationDomDocumentMapping.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

UserConfigurationDomDocumentMapping.jinit_1 <- function(this, userConfigurationInterface) {
    JObject.jinit_0(this)
    UserConfigurationDomDocumentMapping.jfields(this)
        this$userConfigurationInterface <- userConfigurationInterface
    invisible(this)
}
UserConfigurationDomDocumentMapping.jnew_1 <- function(jp1) { this <- JR.newObject(UserConfigurationDomDocumentMapping.jclass); UserConfigurationDomDocumentMapping.jinit_1(this, jp1); this }

UserConfigurationDomDocumentMapping.jvm_toXmlDoc_0 <- function(this) {
        document <- DomDocumentHelper.jm_create_0()
        node <- JR.send(UserConfigurationView.jnew_1(this$userConfigurationInterface), "jm_toXmlNode_1", document)
        JR.send(document, "jm_appendChild_1", node)
        return(document)
}
JR.defineMethod(UserConfigurationDomDocumentMapping.jclass, "jm_toXmlDoc_0", UserConfigurationDomDocumentMapping.jvm_toXmlDoc_0)

UserConfigurationDomDocumentMapping.jvm_toDomDocumentString_0 <- function(this) {
        return(XmlDocumentHelper.jm_toString_1(JR.send(this, "jm_toXmlDoc_0")))
}
JR.defineMethod(UserConfigurationDomDocumentMapping.jclass, "jm_toDomDocumentString_0", UserConfigurationDomDocumentMapping.jvm_toDomDocumentString_0)



