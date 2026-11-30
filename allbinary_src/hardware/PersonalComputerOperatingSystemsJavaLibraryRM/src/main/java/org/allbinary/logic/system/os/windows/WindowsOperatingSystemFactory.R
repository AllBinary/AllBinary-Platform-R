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
# package org.allbinary.logic.system.os.windows

WindowsOperatingSystemFactory.jclass <- JR.newClass("WindowsOperatingSystemFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
WindowsOperatingSystemFactory.jcell_instance <- NULL
WindowsOperatingSystemFactory.jclinitDone <- FALSE
WindowsOperatingSystemFactory.jclinit <- function() {
    if (!WindowsOperatingSystemFactory.jclinitDone) {
        WindowsOperatingSystemFactory.jclinitDone <<- TRUE
        WindowsOperatingSystemFactory.jcell_instance <<- WindowsOperatingSystemFactory.jnew_0()
    }
    invisible(NULL)
}
WindowsOperatingSystemFactory.jstatic_instance <- function() { WindowsOperatingSystemFactory.jclinit(); WindowsOperatingSystemFactory.jcell_instance }
WindowsOperatingSystemFactory.jsetstatic_instance <- function(jvalue) { WindowsOperatingSystemFactory.jclinit(); WindowsOperatingSystemFactory.jcell_instance <<- jvalue; invisible(jvalue) }

WindowsOperatingSystemFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

WindowsOperatingSystemFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    WindowsOperatingSystemFactory.jfields(this)
    invisible(this)
}
WindowsOperatingSystemFactory.jnew_0 <- function() { this <- JR.newObject(WindowsOperatingSystemFactory.jclass); WindowsOperatingSystemFactory.jinit_0(this); this }

WindowsOperatingSystemFactory.jm_getInstance_0 <- function() {
        return(WindowsOperatingSystemFactory.jstatic_instance())
}

WindowsOperatingSystemFactory.jvm_getOperatingSystemInstance_0 <- function(this) {
        jcaught1 <- tryCatch({
            operatingSystems <- OperatingSystems.jm_getInstance_0()
            osName <- JR.send(SystemProperties.jm_getInstance_0(), "jm_getName_0")
            operatingSystemInterface <- NULL
            if (JR.same(JR.compareTo(osName, JR.get(operatingSystems, "WINDOWS_NT")), 0)) {
                operatingSystemInterface <- WindowsOS.jnew_0()
            } else if (JR.same(JR.compareTo(osName, JR.get(operatingSystems, "WINDOWS_10")), 0)) {
                operatingSystemInterface <- WindowsOS.jnew_0()
            } else if (JR.same(JR.compareTo(osName, JR.get(operatingSystems, "WINDOWS_11")), 0)) {
                operatingSystemInterface <- WindowsOS.jnew_0()
            } else if (JR.same(JR.compareTo(osName, JR.get(operatingSystems, "WINDOWS2000")), 0)) {
                operatingSystemInterface <- WindowsOS.jnew_0()
            } else if (JR.same(JR.compareTo(osName, JR.get(operatingSystems, "WINDOWS_XP")), 0)) {
                operatingSystemInterface <- WindowsOS.jnew_0()
            } else if (JR.same(JR.compareTo(osName, JR.get(operatingSystems, "WINDOWS_VISTA")), 0)) {
                operatingSystemInterface <- WindowsOS.jnew_0()
            } else {
                if (JR.send(operatingSystems, "jm_isUnknownSpecificOSAllowed_0")) {
                    operatingSystemInterface <- WindowsOS.jnew_0()
                } else {
                    JR.throw(Exception.jnew_1(JR.concat("Specific Windows OS Not Supported: ", JR.str(osName))))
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
JR.defineMethod(WindowsOperatingSystemFactory.jclass, "jm_getOperatingSystemInstance_0", WindowsOperatingSystemFactory.jvm_getOperatingSystemInstance_0)



