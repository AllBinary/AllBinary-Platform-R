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

ContextConfiguration.jclass <- JR.newClass("ContextConfiguration", function() JObject.jclass, function() list(ContextConfigurationInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL, emailServerConfigurationInterface = NULL), FALSE)
ContextConfiguration.jclinitDone <- FALSE
ContextConfiguration.jclinit <- function() {
    if (!ContextConfiguration.jclinitDone) {
        ContextConfiguration.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ContextConfiguration.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

ContextConfiguration.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ContextConfiguration.jfields(this)
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, "ContextConfiguration")
        JR.send(this, "jm_setEmailServerConfigurationInterface_1", EmailServerConfiguration.jnew_0())
    invisible(this)
}
ContextConfiguration.jnew_0 <- function() { this <- JR.newObject(ContextConfiguration.jclass); ContextConfiguration.jinit_0(this); this }

ContextConfiguration.jinit_1 <- function(this, hashMap) {
    JObject.jinit_0(this)
    ContextConfiguration.jfields(this)
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, "ContextConfiguration(HashMap)")
        JR.send(this, "jm_setEmailServerConfigurationInterface_1", EmailServerConfiguration.jnew_1(hashMap))
    invisible(this)
}
ContextConfiguration.jnew_1 <- function(jp1) { this <- JR.newObject(ContextConfiguration.jclass); ContextConfiguration.jinit_1(this, jp1); this }

ContextConfiguration.jvm_getEmailServerConfigurationInterface_0 <- function(this) {
        return(this$emailServerConfigurationInterface)
}
JR.defineMethod(ContextConfiguration.jclass, "jm_getEmailServerConfigurationInterface_0", ContextConfiguration.jvm_getEmailServerConfigurationInterface_0)

ContextConfiguration.jvm_setEmailServerConfigurationInterface_1 <- function(this, emailServerConfigurationInterface) {
        this$emailServerConfigurationInterface <- emailServerConfigurationInterface
}
JR.defineMethod(ContextConfiguration.jclass, "jm_setEmailServerConfigurationInterface_1", ContextConfiguration.jvm_setEmailServerConfigurationInterface_1)



