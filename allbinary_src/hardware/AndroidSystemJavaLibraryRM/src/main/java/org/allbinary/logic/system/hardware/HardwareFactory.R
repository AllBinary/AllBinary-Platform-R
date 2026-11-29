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

HardwareFactory.jclass <- JR.newClass("HardwareFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL, tsUtil = NULL), FALSE)
HardwareFactory.jcell_instance <- NULL
HardwareFactory.jclinitDone <- FALSE
HardwareFactory.jclinit <- function() {
    if (!HardwareFactory.jclinitDone) {
        HardwareFactory.jclinitDone <<- TRUE
        HardwareFactory.jcell_instance <<- HardwareFactory.jnew_0()
    }
    invisible(NULL)
}
HardwareFactory.jstatic_instance <- function() { HardwareFactory.jclinit(); HardwareFactory.jcell_instance }
HardwareFactory.jsetstatic_instance <- function(jvalue) { HardwareFactory.jclinit(); HardwareFactory.jcell_instance <<- jvalue; invisible(jvalue) }

HardwareFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$tsUtil <- TsUtil.jm_getInstance_0()
    invisible(NULL)
}

HardwareFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    HardwareFactory.jfields(this)
    invisible(this)
}
HardwareFactory.jnew_0 <- function() { this <- JR.newObject(HardwareFactory.jclass); HardwareFactory.jinit_0(this); this }

HardwareFactory.jm_getInstance_0 <- function() {
        return(HardwareFactory.jstatic_instance())
}

HardwareFactory.jvm_getInstance_1 <- function(this, os) {
        jcaught1 <- tryCatch({
            operatingSystems <- OperatingSystems.jm_getInstance_0()
            if (JR.send(this$tsUtil, "jm_compareTo_2", JR.send(os, "jm_getName_0"), JR.get(operatingSystems, "ANDROID")) == 0) {
                return(AndroidHardware.jnew_0())
            } else if (JR.send(this$tsUtil, "jm_compareTo_2", JR.send(os, "jm_getName_0"), JR.get(operatingSystems, "HARMONY")) == 0) {
                return(AndroidHardware.jnew_0())
            }
            JR.throw(Exception.jnew_1(JR.concat("No Hardware Imp for: ", JR.str(JR.send(os, "jm_getName_0")))))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_put_4", "Ignoring Exception Returning NoHardware", this, JR.get(commonStrings, "GET_INSTANCE"), e)
            return(NoHardware.jnew_0())
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(HardwareFactory.jclass, "jm_getInstance_1", HardwareFactory.jvm_getInstance_1)



