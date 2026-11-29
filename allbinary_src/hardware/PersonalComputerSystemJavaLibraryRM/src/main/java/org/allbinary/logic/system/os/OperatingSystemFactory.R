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
# package org.allbinary.logic.system.os

OperatingSystemFactory.jclass <- JR.newClass("OperatingSystemFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, genericOperatingSystem = NULL, hasDetected = FALSE), FALSE)
OperatingSystemFactory.jcell_instance <- NULL
OperatingSystemFactory.jclinitDone <- FALSE
OperatingSystemFactory.jclinit <- function() {
    if (!OperatingSystemFactory.jclinitDone) {
        OperatingSystemFactory.jclinitDone <<- TRUE
        OperatingSystemFactory.jcell_instance <<- OperatingSystemFactory.jnew_0()
    }
    invisible(NULL)
}
OperatingSystemFactory.jstatic_instance <- function() { OperatingSystemFactory.jclinit(); OperatingSystemFactory.jcell_instance }
OperatingSystemFactory.jsetstatic_instance <- function(jvalue) { OperatingSystemFactory.jclinit(); OperatingSystemFactory.jcell_instance <<- jvalue; invisible(jvalue) }

OperatingSystemFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$genericOperatingSystem <- NoOperatingSystem.jstatic_NO_OPERATING_SYSTEM()
    this$hasDetected <- FALSE
    invisible(NULL)
}

OperatingSystemFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    OperatingSystemFactory.jfields(this)
    invisible(this)
}
OperatingSystemFactory.jnew_0 <- function() { this <- JR.newObject(OperatingSystemFactory.jclass); OperatingSystemFactory.jinit_0(this); this }

OperatingSystemFactory.jm_getInstance_0 <- function() {
        return(OperatingSystemFactory.jstatic_instance())
}

OperatingSystemFactory.jvm_getOperatingSystemInstance_0 <- function(this) {
        jcaught1 <- tryCatch({
            operatingSystems <- OperatingSystems.jm_getInstance_0()
            systemProperties <- SystemProperties.jm_getInstance_0()
            osName <- JR.send(systemProperties, "jm_getName_0")
            osArch <- JR.send(systemProperties, "jm_getArch_0")
            osVersion <- JR.send(systemProperties, "jm_getVersion_0")
            if (!this$hasDetected) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("osName: ", JR.str(osName)), this, JR.get(this$commonStrings, "GET_INSTANCE"))
                this$hasDetected <- TRUE
                if (JR.indexOf(osName, JR.get(operatingSystems, "LINUX")) >= 0) {
                    if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "FACTORYERROR"))) {
                        JR.send(this$logUtil, "jm_putF_3", "Found a Linux OS", this, JR.get(this$commonStrings, "GET_INSTANCE"))
                    }
                    this$genericOperatingSystem <- JR.send(LinuxOperatingSystemFactory.jm_getInstance_0(), "jm_getOperatingSystemInstance_0")
                } else if (JR.indexOf(osName, JR.get(operatingSystems, "WINDOWS")) >= 0) {
                    if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "FACTORYERROR"))) {
                        JR.send(this$logUtil, "jm_putF_3", "Found a Windows OS", this, JR.get(this$commonStrings, "GET_INSTANCE"))
                    }
                    this$genericOperatingSystem <- JR.send(WindowsOperatingSystemFactory.jm_getInstance_0(), "jm_getOperatingSystemInstance_0")
                } else if (JR.indexOf(osName, JR.get(operatingSystems, "SOLARIS")) >= 0) {
                    if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "FACTORYERROR"))) {
                        JR.send(this$logUtil, "jm_putF_3", "Found a Solaris OS", this, JR.get(this$commonStrings, "GET_INSTANCE"))
                    }
                    this$genericOperatingSystem <- JR.send(SolarisOperatingSystemFactory.jm_getInstance_0(), "jm_getOperatingSystemInstance_0")
                } else {
                    JR.throw(Exception.jnew_1(JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "OS Not Supported: "), "jm_append_1", osName))))
                }
                log <- LogFactory.jm_getInstanceF_3(JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "OperatingSystem Info: "), "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", this$genericOperatingSystem))), this, JR.get(this$commonStrings, "GET_INSTANCE"))
                JR.println(JR.str(JR.toString(log)))
                JR.send(this$logUtil, "jm_putL_1", log)
            }
            return(this$genericOperatingSystem)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "FACTORYERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "GET_INSTANCE"), e)
            }
            return(NoOperatingSystem.jstatic_NO_OPERATING_SYSTEM())
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(OperatingSystemFactory.jclass, "jm_getOperatingSystemInstance_0", OperatingSystemFactory.jvm_getOperatingSystemInstance_0)



