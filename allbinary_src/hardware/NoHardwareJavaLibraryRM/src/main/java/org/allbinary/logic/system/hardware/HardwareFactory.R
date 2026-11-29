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
    list(SINGLETON = NULL), FALSE)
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
    this$SINGLETON <- NoHardware.jm_getInstance_0()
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
            return(this$SINGLETON)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(HardwareFactory.jclass, "jm_getInstance_1", HardwareFactory.jvm_getInstance_1)



