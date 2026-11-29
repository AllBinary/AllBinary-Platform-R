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
# package org.allbinary.bundle.logic.preloader

AllBinaryPreloaderActivator.jclass <- JR.newClass("AllBinaryPreloaderActivator", function() JObject.jclass, function() list(BundleActivator.jclass),
    list(logUtil = NULL, commonStrings = NULL), FALSE)
AllBinaryPreloaderActivator.jcell_context <- NULL
AllBinaryPreloaderActivator.jcell_CRYPT_REGISTRY_NAME <- NULL
AllBinaryPreloaderActivator.jclinitDone <- FALSE
AllBinaryPreloaderActivator.jclinit <- function() {
    if (!AllBinaryPreloaderActivator.jclinitDone) {
        AllBinaryPreloaderActivator.jclinitDone <<- TRUE
        AllBinaryPreloaderActivator.jcell_CRYPT_REGISTRY_NAME <<- "bundle.abcs.logic.system.loader.CryptService"
    }
    invisible(NULL)
}
AllBinaryPreloaderActivator.jstatic_context <- function() { AllBinaryPreloaderActivator.jclinit(); AllBinaryPreloaderActivator.jcell_context }
AllBinaryPreloaderActivator.jsetstatic_context <- function(jvalue) { AllBinaryPreloaderActivator.jclinit(); AllBinaryPreloaderActivator.jcell_context <<- jvalue; invisible(jvalue) }
AllBinaryPreloaderActivator.jstatic_CRYPT_REGISTRY_NAME <- function() { AllBinaryPreloaderActivator.jclinit(); AllBinaryPreloaderActivator.jcell_CRYPT_REGISTRY_NAME }
AllBinaryPreloaderActivator.jsetstatic_CRYPT_REGISTRY_NAME <- function(jvalue) { AllBinaryPreloaderActivator.jclinit(); AllBinaryPreloaderActivator.jcell_CRYPT_REGISTRY_NAME <<- jvalue; invisible(jvalue) }

AllBinaryPreloaderActivator.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
}

AllBinaryPreloaderActivator.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AllBinaryPreloaderActivator.jfields(this)
    invisible(this)
}
AllBinaryPreloaderActivator.jnew_0 <- function() { this <- JR.newObject(AllBinaryPreloaderActivator.jclass); AllBinaryPreloaderActivator.jinit_0(this); this }

AllBinaryPreloaderActivator.jm_getBundleContext_0 <- function() {
        return(AllBinaryPreloaderActivator.jstatic_context())
}

AllBinaryPreloaderActivator.jvm_start_1 <- function(this, context) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, "start")
            AllBinaryPreloaderActivator.jsetstatic_context(context)
            JR.send(this, "jm_registerAsService_0")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "start", e)
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AllBinaryPreloaderActivator.jclass, "jm_start_1", AllBinaryPreloaderActivator.jvm_start_1)

AllBinaryPreloaderActivator.jvm_registerAsService_0 <- function(this) {
        properties <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashtable_0")
        serviceRegistration <- JR.send(AllBinaryPreloaderActivator.jstatic_context(), "jm_registerService_3", AllBinaryPreloaderActivator.jstatic_CRYPT_REGISTRY_NAME(), CryptServiceFactory.jnew_0(), properties)
        serviceReference <- JR.send(serviceRegistration, "jm_getReference_0")
        serviceReference <- JR.send(AllBinaryPreloaderActivator.jstatic_context(), "jm_getServiceReference_1", AllBinaryPreloaderActivator.jstatic_CRYPT_REGISTRY_NAME())
        if (is.null(serviceReference)) {
            JR.throw(Exception.jnew_1("No Such Service Reference"))
        }
}
JR.defineMethod(AllBinaryPreloaderActivator.jclass, "jm_registerAsService_0", AllBinaryPreloaderActivator.jvm_registerAsService_0)

AllBinaryPreloaderActivator.jvm_stop_1 <- function(this, context) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, "stop")
}
JR.defineMethod(AllBinaryPreloaderActivator.jclass, "jm_stop_1", AllBinaryPreloaderActivator.jvm_stop_1)



