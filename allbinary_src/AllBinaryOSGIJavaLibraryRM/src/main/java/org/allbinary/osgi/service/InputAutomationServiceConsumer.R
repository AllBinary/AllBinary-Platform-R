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
# package org.allbinary.osgi.service

InputAutomationServiceConsumer.jclass <- JR.newClass("InputAutomationServiceConsumer", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, osgiServiceUtil = NULL, registryName = NULL, bundleContext = NULL, osgiServiceVisitorInterface = NULL), FALSE)
InputAutomationServiceConsumer.jclinitDone <- FALSE
InputAutomationServiceConsumer.jclinit <- function() {
    if (!InputAutomationServiceConsumer.jclinitDone) {
        InputAutomationServiceConsumer.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

InputAutomationServiceConsumer.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$osgiServiceUtil <- OSGIServiceUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

InputAutomationServiceConsumer.jinit_3 <- function(this, registryName, bundleContext, osgiServiceVisitorInterface) {
    JObject.jinit_0(this)
    InputAutomationServiceConsumer.jfields(this)
        JR.send(this, "jm_setRegistryName_1", registryName)
        JR.send(this, "jm_setBundleContext_1", bundleContext)
        JR.send(this, "jm_setOsgiServiceVisitorInterface_1", osgiServiceVisitorInterface)
    invisible(this)
}
InputAutomationServiceConsumer.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(InputAutomationServiceConsumer.jclass); InputAutomationServiceConsumer.jinit_3(this, jp1, jp2, jp3); this }

InputAutomationServiceConsumer.jvm_process_0 <- function(this) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "PROCESS"))
        vector <- JR.send(this$osgiServiceUtil, "jm_getServicesObjectVector_2", JR.send(this, "jm_getBundleContext_0"), JR.send(this, "jm_getServiceReferences_0"))
        JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.concat("Processing ", JR.str(JR.send(vector, "jm_size_0")))), " Services"), this, JR.get(this$commonStrings, "PROCESS"))
        size <- JR.send(vector, "jm_size_0")
        osgiServiceInterface <- NULL
        {
            index <- 0
            while (index < size) {
            osgiServiceInterface <- JR.send(vector, "jm_get_1", index)
            if (!JR.send(JR.send(this, "jm_getOsgiServiceVisitorInterface_0"), "jm_visit_1", osgiServiceInterface)) {
                JR.throw(Exception.jnew_1(JR.concat("Unable to process service: ", JR.str(osgiServiceInterface))))
            }
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(InputAutomationServiceConsumer.jclass, "jm_process_0", InputAutomationServiceConsumer.jvm_process_0)

InputAutomationServiceConsumer.jvm_getServiceReferences_0 <- function(this) {
        return(JR.send(JR.send(this, "jm_getBundleContext_0"), "jm_getServiceReferences_2", JR.send(this, "jm_getRegistryName_0"), NULL))
}
JR.defineMethod(InputAutomationServiceConsumer.jclass, "jm_getServiceReferences_0", InputAutomationServiceConsumer.jvm_getServiceReferences_0)

InputAutomationServiceConsumer.jvm_getBundleContext_0 <- function(this) {
        return(this$bundleContext)
}
JR.defineMethod(InputAutomationServiceConsumer.jclass, "jm_getBundleContext_0", InputAutomationServiceConsumer.jvm_getBundleContext_0)

InputAutomationServiceConsumer.jvm_setBundleContext_1 <- function(this, aBundleContext) {
        this$bundleContext <- aBundleContext
}
JR.defineMethod(InputAutomationServiceConsumer.jclass, "jm_setBundleContext_1", InputAutomationServiceConsumer.jvm_setBundleContext_1)

InputAutomationServiceConsumer.jvm_getRegistryName_0 <- function(this) {
        return(this$registryName)
}
JR.defineMethod(InputAutomationServiceConsumer.jclass, "jm_getRegistryName_0", InputAutomationServiceConsumer.jvm_getRegistryName_0)

InputAutomationServiceConsumer.jvm_setRegistryName_1 <- function(this, registryName) {
        this$registryName <- registryName
}
JR.defineMethod(InputAutomationServiceConsumer.jclass, "jm_setRegistryName_1", InputAutomationServiceConsumer.jvm_setRegistryName_1)

InputAutomationServiceConsumer.jvm_getOsgiServiceVisitorInterface_0 <- function(this) {
        return(this$osgiServiceVisitorInterface)
}
JR.defineMethod(InputAutomationServiceConsumer.jclass, "jm_getOsgiServiceVisitorInterface_0", InputAutomationServiceConsumer.jvm_getOsgiServiceVisitorInterface_0)

InputAutomationServiceConsumer.jvm_setOsgiServiceVisitorInterface_1 <- function(this, osgiServiceVisitorInterface) {
        this$osgiServiceVisitorInterface <- osgiServiceVisitorInterface
}
JR.defineMethod(InputAutomationServiceConsumer.jclass, "jm_setOsgiServiceVisitorInterface_1", InputAutomationServiceConsumer.jvm_setOsgiServiceVisitorInterface_1)



