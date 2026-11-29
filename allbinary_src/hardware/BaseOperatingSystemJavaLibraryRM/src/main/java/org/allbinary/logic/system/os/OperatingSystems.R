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

OperatingSystems.jclass <- JR.newClass("OperatingSystems", function() JObject.jclass, function() list(),
    list(LINUX = NULL, WINDOWS = NULL, SOLARIS = NULL, WINDOWS2000 = NULL, WINDOWS_NT = NULL, WINDOWS_10 = NULL, WINDOWS_11 = NULL, WINDOWS_VISTA = NULL, WINDOWS_XP = NULL, ANDROID = NULL, HARMONY = NULL, unknownSpecificOSAllowed = FALSE), FALSE)
OperatingSystems.jcell_instance <- NULL
OperatingSystems.jclinitDone <- FALSE
OperatingSystems.jclinit <- function() {
    if (!OperatingSystems.jclinitDone) {
        OperatingSystems.jclinitDone <<- TRUE
        OperatingSystems.jcell_instance <<- OperatingSystems.jnew_0()
    }
    invisible(NULL)
}
OperatingSystems.jstatic_instance <- function() { OperatingSystems.jclinit(); OperatingSystems.jcell_instance }
OperatingSystems.jsetstatic_instance <- function(jvalue) { OperatingSystems.jclinit(); OperatingSystems.jcell_instance <<- jvalue; invisible(jvalue) }

OperatingSystems.jfields <- function(this) {
    this$LINUX <- "Linux"
    this$WINDOWS <- "Windows"
    this$SOLARIS <- "Solaris"
    this$WINDOWS2000 <- "Windows 2000"
    this$WINDOWS_NT <- "Windows NT"
    this$WINDOWS_10 <- "Windows 10"
    this$WINDOWS_11 <- "Windows 11"
    this$WINDOWS_VISTA <- "Windows Vista"
    this$WINDOWS_XP <- "Windows XP"
    this$ANDROID <- this$LINUX
    this$HARMONY <- "HarmonyOS"
    this$unknownSpecificOSAllowed <- TRUE
    invisible(NULL)
}

OperatingSystems.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    OperatingSystems.jfields(this)
    invisible(this)
}
OperatingSystems.jnew_0 <- function() { this <- JR.newObject(OperatingSystems.jclass); OperatingSystems.jinit_0(this); this }

OperatingSystems.jvm_isUnknownSpecificOSAllowed_0 <- function(this) {
        return(this$unknownSpecificOSAllowed)
}
JR.defineMethod(OperatingSystems.jclass, "jm_isUnknownSpecificOSAllowed_0", OperatingSystems.jvm_isUnknownSpecificOSAllowed_0)

OperatingSystems.jvm_setUnknownSpecificOSAllowed_1 <- function(this, aUnknownSpecificOSAllowed) {
        this$unknownSpecificOSAllowed <- aUnknownSpecificOSAllowed
}
JR.defineMethod(OperatingSystems.jclass, "jm_setUnknownSpecificOSAllowed_1", OperatingSystems.jvm_setUnknownSpecificOSAllowed_1)

OperatingSystems.jm_getInstance_0 <- function() {
        return(OperatingSystems.jstatic_instance())
}



