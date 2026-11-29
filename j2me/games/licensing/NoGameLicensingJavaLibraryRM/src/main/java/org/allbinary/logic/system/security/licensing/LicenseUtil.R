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
# package org.allbinary.logic.system.security.licensing

LicenseUtil.jclass <- JR.newClass("LicenseUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
LicenseUtil.jcell_instance <- NULL
LicenseUtil.jclinitDone <- FALSE
LicenseUtil.jclinit <- function() {
    if (!LicenseUtil.jclinitDone) {
        LicenseUtil.jclinitDone <<- TRUE
        LicenseUtil.jcell_instance <<- LicenseUtil.jnew_0()
    }
    invisible(NULL)
}
LicenseUtil.jstatic_instance <- function() { LicenseUtil.jclinit(); LicenseUtil.jcell_instance }
LicenseUtil.jsetstatic_instance <- function(jvalue) { LicenseUtil.jclinit(); LicenseUtil.jcell_instance <<- jvalue; invisible(jvalue) }

LicenseUtil.jfields <- function(this) {
    invisible(NULL)
}
LicenseUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LicenseUtil.jfields(this)
    invisible(this)
}
LicenseUtil.jnew_0 <- function() { this <- JR.newObject(LicenseUtil.jclass); LicenseUtil.jinit_0(this); this }

LicenseUtil.jm_getInstance_0 <- function() {
        return(LicenseUtil.jstatic_instance())
}

LicenseUtil.jvm_init_0 <- function(this) {
}
JR.defineMethod(LicenseUtil.jclass, "jm_init_0", LicenseUtil.jvm_init_0)

LicenseUtil.jvm_isRunning_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(LicenseUtil.jclass, "jm_isRunning_0", LicenseUtil.jvm_isRunning_0)

LicenseUtil.jvm_setRunning_1 <- function(this, running) {
}
JR.defineMethod(LicenseUtil.jclass, "jm_setRunning_1", LicenseUtil.jvm_setRunning_1)

LicenseUtil.jvm_shouldWait_1 <- function(this, commandListener) {
        return(JR.send(this, "jm_isRunning_0"))
}
JR.defineMethod(LicenseUtil.jclass, "jm_shouldWait_1", LicenseUtil.jvm_shouldWait_1)



