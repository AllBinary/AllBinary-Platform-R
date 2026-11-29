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
# package org.allbinary.business.user.modules.admin.configuration

AdminConfiguration.jclass <- JR.newClass("AdminConfiguration", function() JObject.jclass, function() list(AdminConfigurationInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL, contextConfigurationInterface = NULL), FALSE)
AdminConfiguration.jclinitDone <- FALSE
AdminConfiguration.jclinit <- function() {
    if (!AdminConfiguration.jclinitDone) {
        AdminConfiguration.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AdminConfiguration.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

AdminConfiguration.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AdminConfiguration.jfields(this)
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        this$contextConfigurationInterface <- JR.send(ContextConfigurationInterfaceFactory.jm_getInstance_0(), "jm_getInstance_1", AdminConfigurationData.jstatic_CONTEXTNAME())
    invisible(this)
}
AdminConfiguration.jnew_0 <- function() { this <- JR.newObject(AdminConfiguration.jclass); AdminConfiguration.jinit_0(this); this }

AdminConfiguration.jinit_1 <- function(this, jp1) {
    invisible(this)
}
AdminConfiguration.jnew_1 <- function(jp1) { this <- JR.newObject(AdminConfiguration.jclass); AdminConfiguration.jinit_1(this, jp1); this }

AdminConfiguration.jvm_getFormData_1 <- function(this, storeHashMap) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, "getFormData")
        JR.send(this, "jm_setContextConfigurationInterface_1", ContextConfiguration.jnew_1(storeHashMap))
}
JR.defineMethod(AdminConfiguration.jclass, "jm_getFormData_1", AdminConfiguration.jvm_getFormData_1)

AdminConfiguration.jvm_write_0 <- function(this) {
        contextConfigurationDomDocumentMapping <- ContextConfigurationDomDocumentMapping.jnew_1(JR.send(this, "jm_getContextConfigurationInterface_0"))
        cryptFileWriter <- CryptFileWriter.jnew_2(JR.get(ContextConfigurationData.jm_getInstance_0(), "UNCRYPTED_EXTENSION"), JR.get(ContextConfigurationData.jm_getInstance_0(), "ENCRYPTED_EXTENSION"))
        JR.send(cryptFileWriter, "jm_write_2", ContextConfigurationPathUtil.jm_getAbPath_1(AdminConfigurationData.jstatic_CONTEXTNAME()), JR.send(contextConfigurationDomDocumentMapping, "jm_toXmlDoc_0"))
}
JR.defineMethod(AdminConfiguration.jclass, "jm_write_0", AdminConfiguration.jvm_write_0)

AdminConfiguration.jvm_getContextConfigurationInterface_0 <- function(this) {
        return(this$contextConfigurationInterface)
}
JR.defineMethod(AdminConfiguration.jclass, "jm_getContextConfigurationInterface_0", AdminConfiguration.jvm_getContextConfigurationInterface_0)

AdminConfiguration.jvm_setContextConfigurationInterface_1 <- function(this, contextConfigurationInterface) {
        this$contextConfigurationInterface <- contextConfigurationInterface
}
JR.defineMethod(AdminConfiguration.jclass, "jm_setContextConfigurationInterface_1", AdminConfiguration.jvm_setContextConfigurationInterface_1)



