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
# package org.allbinary.business.context.configuration

ContextConfigurationView.jclass <- JR.newClass("ContextConfigurationView", function() JObject.jclass, function() list(DomNodeInterface.jclass),
    list(contextConfigurationInterface = NULL), FALSE)
ContextConfigurationView.jclinitDone <- FALSE
ContextConfigurationView.jclinit <- function() {
    if (!ContextConfigurationView.jclinitDone) {
        ContextConfigurationView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ContextConfigurationView.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

ContextConfigurationView.jinit_1 <- function(this, jp1) {
    invisible(this)
}
ContextConfigurationView.jnew_1 <- function(jp1) { this <- JR.newObject(ContextConfigurationView.jclass); ContextConfigurationView.jinit_1(this, jp1); this }

ContextConfigurationView.jvm_getContextConfigurationInterface_0 <- function(this) {
        return(this$contextConfigurationInterface)
}
JR.defineMethod(ContextConfigurationView.jclass, "jm_getContextConfigurationInterface_0", ContextConfigurationView.jvm_getContextConfigurationInterface_0)

ContextConfigurationView.jvm_toXmlNode_1 <- function(this, document) {
        node <- JR.send(document, "jm_createElement_1", JR.get(ContextConfigurationData.jm_getInstance_0(), "NAME"))
        emailServerConfigurationView <- EmailServerConfigurationView.jnew_1(JR.send(JR.send(this, "jm_getContextConfigurationInterface_0"), "jm_getEmailServerConfigurationInterface_0"))
        JR.send(node, "jm_appendChild_1", JR.send(emailServerConfigurationView, "jm_toXmlNode_1", document))
        return(node)
}
JR.defineMethod(ContextConfigurationView.jclass, "jm_toXmlNode_1", ContextConfigurationView.jvm_toXmlNode_1)



