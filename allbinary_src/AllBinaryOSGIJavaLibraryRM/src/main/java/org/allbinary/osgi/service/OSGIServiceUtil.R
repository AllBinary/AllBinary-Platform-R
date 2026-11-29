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

OSGIServiceUtil.jclass <- JR.newClass("OSGIServiceUtil", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
OSGIServiceUtil.jcell_instance <- NULL
OSGIServiceUtil.jclinitDone <- FALSE
OSGIServiceUtil.jclinit <- function() {
    if (!OSGIServiceUtil.jclinitDone) {
        OSGIServiceUtil.jclinitDone <<- TRUE
        OSGIServiceUtil.jcell_instance <<- OSGIServiceUtil.jnew_0()
    }
    invisible(NULL)
}
OSGIServiceUtil.jstatic_instance <- function() { OSGIServiceUtil.jclinit(); OSGIServiceUtil.jcell_instance }
OSGIServiceUtil.jsetstatic_instance <- function(jvalue) { OSGIServiceUtil.jclinit(); OSGIServiceUtil.jcell_instance <<- jvalue; invisible(jvalue) }

OSGIServiceUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

OSGIServiceUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    OSGIServiceUtil.jfields(this)
    invisible(this)
}
OSGIServiceUtil.jnew_0 <- function() { this <- JR.newObject(OSGIServiceUtil.jclass); OSGIServiceUtil.jinit_0(this); this }

OSGIServiceUtil.jm_getInstance_0 <- function() {
        return(OSGIServiceUtil.jstatic_instance())
}

OSGIServiceUtil.jvm_getServicesObjectVector_2 <- function(this, bundleContext, serviceReferences) {
        vector <- BasicArrayListD.jnew_0()
        if (!is.null(serviceReferences)) {
            size <- JR.alength(serviceReferences)
            JR.send(this$logUtil, "jm_putF_3", JR.concat("Service References: ", JR.str(size)), this, "getServicesObjectVector")
            {
                index <- 0
                while (index < size) {
                serviceReference <- JR.aget(serviceReferences, index)
                if (!is.null(serviceReference)) {
                    osgiServiceInterface <- JR.send(bundleContext, "jm_getService_1", serviceReference)
                    if (is.null(osgiServiceInterface)) {
                        JR.throw(Exception.jnew_1("No Service For Reference"))
                    }
                    JR.send(vector, "jm_add_1", osgiServiceInterface)
                }
                    index <- JR.i32(index + 1)
                }
            }
        }
        return(vector)
}
JR.defineMethod(OSGIServiceUtil.jclass, "jm_getServicesObjectVector_2", OSGIServiceUtil.jvm_getServicesObjectVector_2)



