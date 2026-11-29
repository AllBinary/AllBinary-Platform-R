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
    list(logUtil = NULL, genericOperatingSystem = NULL), FALSE)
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
    this$genericOperatingSystem <- NoOperatingSystem.jstatic_NO_OPERATING_SYSTEM()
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
        commonStrings <- CommonStrings.jm_getInstance_0()
        jcaught1 <- tryCatch({
            osString <- JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "OperatingSystem Info: "), "jm_append_1", JR.toString(this$genericOperatingSystem)))
            JR.println(JR.str(osString))
            JR.send(this$logUtil, "jm_putF_3", osString, this, JR.get(commonStrings, "GET_INSTANCE"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "GET_INSTANCE"), e)
            } else JR.throw(jcaught1)
        }
        return(this$genericOperatingSystem)
}
JR.defineMethod(OperatingSystemFactory.jclass, "jm_getOperatingSystemInstance_0", OperatingSystemFactory.jvm_getOperatingSystemInstance_0)



