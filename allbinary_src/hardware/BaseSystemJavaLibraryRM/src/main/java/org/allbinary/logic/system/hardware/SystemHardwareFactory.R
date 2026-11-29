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
# package org.allbinary.logic.system.hardware

SystemHardwareFactory.jclass <- JR.newClass("SystemHardwareFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, hardwareInterface = NULL), FALSE)
SystemHardwareFactory.jcell_instance <- NULL
SystemHardwareFactory.jclinitDone <- FALSE
SystemHardwareFactory.jclinit <- function() {
    if (!SystemHardwareFactory.jclinitDone) {
        SystemHardwareFactory.jclinitDone <<- TRUE
        SystemHardwareFactory.jcell_instance <<- SystemHardwareFactory.jnew_0()
    }
    invisible(NULL)
}
SystemHardwareFactory.jstatic_instance <- function() { SystemHardwareFactory.jclinit(); SystemHardwareFactory.jcell_instance }
SystemHardwareFactory.jsetstatic_instance <- function(jvalue) { SystemHardwareFactory.jclinit(); SystemHardwareFactory.jcell_instance <<- jvalue; invisible(jvalue) }

SystemHardwareFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$hardwareInterface <- NoHardware.jm_getInstance_0()
    invisible(NULL)
}

SystemHardwareFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    SystemHardwareFactory.jfields(this)
    invisible(this)
}
SystemHardwareFactory.jnew_0 <- function() { this <- JR.newObject(SystemHardwareFactory.jclass); SystemHardwareFactory.jinit_0(this); this }

SystemHardwareFactory.jm_getInstance_0 <- function() {
        return(SystemHardwareFactory.jstatic_instance())
}

SystemHardwareFactory.jvm_getInstance_1 <- function(this, operatingSystemInterface) {
        jcaught1 <- tryCatch({
            if (JR.same(this$hardwareInterface, NoHardware.jm_getInstance_0())) {
                this$hardwareInterface <- JR.send(HardwareFactory.jm_getInstance_0(), "jm_getInstance_1", operatingSystemInterface)
            }
            JR.send(this$logUtil, "jm_putF_3", "Found Hardware", this, JR.get(this$commonStrings, "CONSTRUCTOR"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "CONSTRUCTOR"), e)
            } else JR.throw(jcaught1)
        }
        return(this$hardwareInterface)
}
JR.defineMethod(SystemHardwareFactory.jclass, "jm_getInstance_1", SystemHardwareFactory.jvm_getInstance_1)

SystemHardwareFactory.jm_static_toString_0 <- function() {
        systemHardwareFactory <- SystemHardwareFactory.jm_getInstance_0()
        osBuffer <- StringMaker.jnew_0()
        JR.send(osBuffer, "jm_append_1", "Hardware Info: \n")
        if (!is.null(JR.get(systemHardwareFactory, "hardwareInterface"))) {
            JR.send(osBuffer, "jm_append_1", JR.toString(JR.get(systemHardwareFactory, "hardwareInterface")))
        } else {
            JR.send(osBuffer, "jm_append_1", JR.get(StringUtil.jm_getInstance_0(), "NULL_STRING"))
        }
        return(JR.toString(osBuffer))
}



