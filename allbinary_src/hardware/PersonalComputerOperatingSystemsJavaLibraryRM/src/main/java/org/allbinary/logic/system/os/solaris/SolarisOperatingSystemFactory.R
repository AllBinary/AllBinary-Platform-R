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
# package org.allbinary.logic.system.os.solaris

SolarisOperatingSystemFactory.jclass <- JR.newClass("SolarisOperatingSystemFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
SolarisOperatingSystemFactory.jcell_instance <- NULL
SolarisOperatingSystemFactory.jclinitDone <- FALSE
SolarisOperatingSystemFactory.jclinit <- function() {
    if (!SolarisOperatingSystemFactory.jclinitDone) {
        SolarisOperatingSystemFactory.jclinitDone <<- TRUE
        SolarisOperatingSystemFactory.jcell_instance <<- SolarisOperatingSystemFactory.jnew_0()
    }
    invisible(NULL)
}
SolarisOperatingSystemFactory.jstatic_instance <- function() { SolarisOperatingSystemFactory.jclinit(); SolarisOperatingSystemFactory.jcell_instance }
SolarisOperatingSystemFactory.jsetstatic_instance <- function(jvalue) { SolarisOperatingSystemFactory.jclinit(); SolarisOperatingSystemFactory.jcell_instance <<- jvalue; invisible(jvalue) }

SolarisOperatingSystemFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

SolarisOperatingSystemFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    SolarisOperatingSystemFactory.jfields(this)
    invisible(this)
}
SolarisOperatingSystemFactory.jnew_0 <- function() { this <- JR.newObject(SolarisOperatingSystemFactory.jclass); SolarisOperatingSystemFactory.jinit_0(this); this }

SolarisOperatingSystemFactory.jm_getInstance_0 <- function() {
        return(SolarisOperatingSystemFactory.jstatic_instance())
}

SolarisOperatingSystemFactory.jvm_getOperatingSystemInstance_0 <- function(this) {
        jcaught1 <- tryCatch({
            operatingSystems <- OperatingSystems.jm_getInstance_0()
            osName <- JR.send(SystemProperties.jm_getInstance_0(), "jm_getName_0")
            operatingSystemInterface <- NULL
            if (JR.same(JR.compareTo(osName, JR.get(operatingSystems, "SOLARIS")), 0)) {
                operatingSystemInterface <- SolarisOS.jnew_0()
            } else {
                if (JR.send(operatingSystems, "jm_isUnknownSpecificOSAllowed_0")) {
                    operatingSystemInterface <- SolarisOS.jnew_0()
                } else {
                    JR.throw(Exception.jnew_1(JR.concat("Specific Solaris OS Not Supported: ", JR.str(osName))))
                }
            }
            return(operatingSystemInterface)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "FACTORYERROR"))) {
                commonStrings <- CommonStrings.jm_getInstance_0()
                JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "GET_INSTANCE"), e)
            }
            return(NoOperatingSystem.jstatic_NO_OPERATING_SYSTEM())
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(SolarisOperatingSystemFactory.jclass, "jm_getOperatingSystemInstance_0", SolarisOperatingSystemFactory.jvm_getOperatingSystemInstance_0)



