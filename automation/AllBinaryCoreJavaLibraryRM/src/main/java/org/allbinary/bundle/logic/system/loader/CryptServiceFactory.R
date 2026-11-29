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
# package org.allbinary.bundle.logic.system.loader

CryptServiceFactory.jclass <- JR.newClass("CryptServiceFactory", function() JObject.jclass, function() list(ServiceFactory.jclass),
    list(logUtil = NULL, commonStrings = NULL, cryptService = NULL), FALSE)
CryptServiceFactory.jclinitDone <- FALSE
CryptServiceFactory.jclinit <- function() {
    if (!CryptServiceFactory.jclinitDone) {
        CryptServiceFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CryptServiceFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$cryptService <- CryptService.jnew_0()
    invisible(NULL)
}

CryptServiceFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CryptServiceFactory.jfields(this)
    invisible(this)
}
CryptServiceFactory.jnew_0 <- function() { this <- JR.newObject(CryptServiceFactory.jclass); CryptServiceFactory.jinit_0(this); this }

CryptServiceFactory.jvm_getService_2 <- function(this, bundle, registration) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, "getService")
        return(this$cryptService)
}
JR.defineMethod(CryptServiceFactory.jclass, "jm_getService_2", CryptServiceFactory.jvm_getService_2)

CryptServiceFactory.jvm_ungetService_3 <- function(this, bundle, registration, service) {
}
JR.defineMethod(CryptServiceFactory.jclass, "jm_ungetService_3", CryptServiceFactory.jvm_ungetService_3)



