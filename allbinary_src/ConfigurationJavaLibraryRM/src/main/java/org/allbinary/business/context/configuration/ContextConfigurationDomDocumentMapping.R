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

ContextConfigurationDomDocumentMapping.jclass <- JR.newClass("ContextConfigurationDomDocumentMapping", function() JObject.jclass, function() list(DomDocumentMappingInterface.jclass),
    list(contextConfigurationInterface = NULL), FALSE)
ContextConfigurationDomDocumentMapping.jclinitDone <- FALSE
ContextConfigurationDomDocumentMapping.jclinit <- function() {
    if (!ContextConfigurationDomDocumentMapping.jclinitDone) {
        ContextConfigurationDomDocumentMapping.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ContextConfigurationDomDocumentMapping.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

ContextConfigurationDomDocumentMapping.jinit_1 <- function(this, contextConfigurationInterface) {
    JObject.jinit_0(this)
    ContextConfigurationDomDocumentMapping.jfields(this)
        this$contextConfigurationInterface <- contextConfigurationInterface
    invisible(this)
}
ContextConfigurationDomDocumentMapping.jnew_1 <- function(jp1) { this <- JR.newObject(ContextConfigurationDomDocumentMapping.jclass); ContextConfigurationDomDocumentMapping.jinit_1(this, jp1); this }

ContextConfigurationDomDocumentMapping.jvm_toXmlDoc_0 <- function(this) {
        document <- DomDocumentHelper.jm_create_0()
        node <- JR.send(ContextConfigurationView.jnew_1(this$contextConfigurationInterface), "jm_toXmlNode_1", document)
        JR.send(document, "jm_appendChild_1", node)
        return(document)
}
JR.defineMethod(ContextConfigurationDomDocumentMapping.jclass, "jm_toXmlDoc_0", ContextConfigurationDomDocumentMapping.jvm_toXmlDoc_0)

ContextConfigurationDomDocumentMapping.jvm_toDomDocumentString_0 <- function(this) {
        return(XmlDocumentHelper.jm_toString_1(JR.send(this, "jm_toXmlDoc_0")))
}
JR.defineMethod(ContextConfigurationDomDocumentMapping.jclass, "jm_toDomDocumentString_0", ContextConfigurationDomDocumentMapping.jvm_toDomDocumentString_0)



