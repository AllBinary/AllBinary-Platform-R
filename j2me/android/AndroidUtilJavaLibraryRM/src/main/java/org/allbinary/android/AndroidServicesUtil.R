# 
# AllBinary Open License Version 1 
# Copyright (c) 2019 AllBinary 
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
# package org.allbinary.android

AndroidServicesUtil.jclass <- JR.newClass("AndroidServicesUtil", function() JObject.jclass, function() list(),
    list(logUtil = NULL, resourceUtil = NULL, SERVICE_LIMIT_MAX = 0, IS_SERVICE_RUNNING = NULL, SERVICE_NOT_FOUND_RUNNING = NULL), FALSE)
AndroidServicesUtil.jcell_instance <- NULL
AndroidServicesUtil.jclinitDone <- FALSE
AndroidServicesUtil.jclinit <- function() {
    if (!AndroidServicesUtil.jclinitDone) {
        AndroidServicesUtil.jclinitDone <<- TRUE
        AndroidServicesUtil.jcell_instance <<- AndroidServicesUtil.jnew_0()
    }
    invisible(NULL)
}
AndroidServicesUtil.jstatic_instance <- function() { AndroidServicesUtil.jclinit(); AndroidServicesUtil.jcell_instance }
AndroidServicesUtil.jsetstatic_instance <- function(jvalue) { AndroidServicesUtil.jclinit(); AndroidServicesUtil.jcell_instance <<- jvalue; invisible(jvalue) }

AndroidServicesUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$resourceUtil <- ResourceUtil.jm_getInstance_0()
    this$SERVICE_LIMIT_MAX <- 1000
    this$IS_SERVICE_RUNNING <- "isServiceRunning"
    this$SERVICE_NOT_FOUND_RUNNING <- "Service not found Running: "
    invisible(NULL)
}
AndroidServicesUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AndroidServicesUtil.jfields(this)
    invisible(this)
}
AndroidServicesUtil.jnew_0 <- function() { this <- JR.newObject(AndroidServicesUtil.jclass); AndroidServicesUtil.jinit_0(this); this }

AndroidServicesUtil.jm_getInstance_0 <- function() {
        return(AndroidServicesUtil.jstatic_instance())
}

AndroidServicesUtil.jvm_isServiceRunning_1 <- function(this, name) {
        activityManager <- JR.send(JR.send(this$resourceUtil, "jm_getContext_0"), "jm_getSystemService_1", Context.jstatic_ACTIVITY_SERVICE())
        runningServicesList <- JR.send(activityManager, "jm_getRunningServices_1", this$SERVICE_LIMIT_MAX)
        runningServiceInfo <- NULL
        serviceComponent <- NULL
        serviceName <- NULL
        size <- JR.send(runningServicesList, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            runningServiceInfo <- JR.send(runningServicesList, "jm_get_1", index)
            serviceComponent <- JR.get(runningServiceInfo, "service")
            serviceName <- JR.toString(serviceComponent)
            if (JR.indexOf(serviceName, name) >= 0) {
                return(TRUE)
            }
                index <- JR.i32(index + 1)
            }
        }
        JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(this$SERVICE_NOT_FOUND_RUNNING), JR.str(name)), this, this$IS_SERVICE_RUNNING)
        return(FALSE)
}
JR.defineMethod(AndroidServicesUtil.jclass, "jm_isServiceRunning_1", AndroidServicesUtil.jvm_isServiceRunning_1)



