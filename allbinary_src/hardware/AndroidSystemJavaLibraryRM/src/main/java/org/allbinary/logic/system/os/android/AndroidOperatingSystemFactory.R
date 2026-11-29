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
# package org.allbinary.logic.system.os.android

AndroidOperatingSystemFactory.jclass <- JR.newClass("AndroidOperatingSystemFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL, tsUtil = NULL), FALSE)
AndroidOperatingSystemFactory.jcell_instance <- NULL
AndroidOperatingSystemFactory.jclinitDone <- FALSE
AndroidOperatingSystemFactory.jclinit <- function() {
    if (!AndroidOperatingSystemFactory.jclinitDone) {
        AndroidOperatingSystemFactory.jclinitDone <<- TRUE
        AndroidOperatingSystemFactory.jcell_instance <<- AndroidOperatingSystemFactory.jnew_0()
    }
    invisible(NULL)
}
AndroidOperatingSystemFactory.jstatic_instance <- function() { AndroidOperatingSystemFactory.jclinit(); AndroidOperatingSystemFactory.jcell_instance }
AndroidOperatingSystemFactory.jsetstatic_instance <- function(jvalue) { AndroidOperatingSystemFactory.jclinit(); AndroidOperatingSystemFactory.jcell_instance <<- jvalue; invisible(jvalue) }

AndroidOperatingSystemFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$tsUtil <- TsUtil.jm_getInstance_0()
    invisible(NULL)
}

AndroidOperatingSystemFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AndroidOperatingSystemFactory.jfields(this)
    invisible(this)
}
AndroidOperatingSystemFactory.jnew_0 <- function() { this <- JR.newObject(AndroidOperatingSystemFactory.jclass); AndroidOperatingSystemFactory.jinit_0(this); this }

AndroidOperatingSystemFactory.jm_getInstance_0 <- function() {
        return(AndroidOperatingSystemFactory.jstatic_instance())
}

AndroidOperatingSystemFactory.jvm_getOperatingSystemInstance_0 <- function(this) {
        jcaught1 <- tryCatch({
            GenericOperatingSystem <- NULL
            systemProperties <- SystemProperties.jm_getInstance_0()
            osName <- JR.send(systemProperties, "jm_getName_0")
            if (JR.send(this$tsUtil, "jm_compareTo_2", osName, JR.get(OperatingSystems.jm_getInstance_0(), "ANDROID")) == 0) {
                GenericOperatingSystem <- AndroidOS.jnew_0()
            } else {
                if (JR.send(OperatingSystems.jm_getInstance_0(), "jm_isUnknownSpecificOSAllowed_0")) {
                    GenericOperatingSystem <- AndroidOS.jnew_0()
                } else {
                    JR.throw(Exception.jnew_1(JR.concat("Specific Android OS Not Supported: ", JR.str(osName))))
                }
            }
            return(GenericOperatingSystem)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_put_4", "Failed to get OperatingSystem returning NoOperatingSystem", this, JR.get(commonStrings, "GET_INSTANCE"), e)
            return(NoOperatingSystem.jstatic_NO_OPERATING_SYSTEM())
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AndroidOperatingSystemFactory.jclass, "jm_getOperatingSystemInstance_0", AndroidOperatingSystemFactory.jvm_getOperatingSystemInstance_0)



