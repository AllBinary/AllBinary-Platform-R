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
# package org.allbinary.osgi

OSGIActivatorUtil.jclass <- JR.newClass("OSGIActivatorUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
OSGIActivatorUtil.jclinitDone <- FALSE
OSGIActivatorUtil.jclinit <- function() {
    if (!OSGIActivatorUtil.jclinitDone) {
        OSGIActivatorUtil.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

OSGIActivatorUtil.jfields <- function(this) {
    invisible(NULL)
}

OSGIActivatorUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    OSGIActivatorUtil.jfields(this)
    invisible(this)
}
OSGIActivatorUtil.jnew_0 <- function() { this <- JR.newObject(OSGIActivatorUtil.jclass); OSGIActivatorUtil.jinit_0(this); this }

OSGIActivatorUtil.jm_registerAsService_3 <- function(bundleContext, anyType, serviceName) {
        OSGIActivatorUtil.jm_registerAsService_4(bundleContext, anyType, serviceName, JR.send(StdUtil.jm_getInstance_0(), "jm_createHashtable_0"))
}

OSGIActivatorUtil.jm_registerAsService_4 <- function(bundleContext, anyType, serviceName, properties) {
        serviceRegistration <- JR.send(bundleContext, "jm_registerService_3", serviceName, anyType, properties)
        serviceReference <- JR.send(serviceRegistration, "jm_getReference_0")
        serviceReference <- JR.send(bundleContext, "jm_getServiceReference_1", serviceName)
        if (JR.same(serviceReference, JR.get(NullServiceReferenceFactory.jm_getInstance_0(), "NULL_SERVICE_REFERENCE"))) {
            JR.throw(Exception.jnew_1("No Such Service Reference"))
        }
}



