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

GenericOperatingSystem.jclass <- JR.newClass("GenericOperatingSystem", function() JObject.jclass, function() list(OperatingSystemInterface.jclass),
    list(osName = NULL, osArch = NULL, osVersion = NULL, characterSet = NULL, scalable = FALSE), FALSE)
GenericOperatingSystem.jclinitDone <- FALSE
GenericOperatingSystem.jclinit <- function() {
    if (!GenericOperatingSystem.jclinitDone) {
        GenericOperatingSystem.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GenericOperatingSystem.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$characterSet <- CharacterSet.jnew_0()
    this$scalable <- FALSE
    invisible(NULL)
}

GenericOperatingSystem.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GenericOperatingSystem.jfields(this)
        systemProperties <- SystemProperties.jm_getInstance_0()
        stringValidationUtil <- StringValidationUtil.jm_getInstance_0()
        EMPTY_STRING <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
        if (JR.send(stringValidationUtil, "jm_isEmpty_1", JR.send(systemProperties, "jm_getName_0"))) {
            this$osName <- EMPTY_STRING
        } else {
            this$osName <- JR.send(systemProperties, "jm_getName_0")
        }
        if (JR.send(stringValidationUtil, "jm_isEmpty_1", JR.send(systemProperties, "jm_getArch_0"))) {
            this$osArch <- EMPTY_STRING
        } else {
            this$osArch <- JR.send(systemProperties, "jm_getArch_0")
        }
        if (JR.send(stringValidationUtil, "jm_isEmpty_1", JR.send(systemProperties, "jm_getVersion_0"))) {
            this$osVersion <- EMPTY_STRING
        } else {
            this$osVersion <- JR.send(systemProperties, "jm_getVersion_0")
        }
    invisible(this)
}
GenericOperatingSystem.jnew_0 <- function() { this <- JR.newObject(GenericOperatingSystem.jclass); GenericOperatingSystem.jinit_0(this); this }

GenericOperatingSystem.jvm_getName_0 <- function(this) {
        return(this$osName)
}
JR.defineMethod(GenericOperatingSystem.jclass, "jm_getName_0", GenericOperatingSystem.jvm_getName_0)

GenericOperatingSystem.jvm_getVersion_0 <- function(this) {
        return(this$osVersion)
}
JR.defineMethod(GenericOperatingSystem.jclass, "jm_getVersion_0", GenericOperatingSystem.jvm_getVersion_0)

GenericOperatingSystem.jvm_getArch_0 <- function(this) {
        return(this$osArch)
}
JR.defineMethod(GenericOperatingSystem.jclass, "jm_getArch_0", GenericOperatingSystem.jvm_getArch_0)

GenericOperatingSystem.jvm_getCharacterSet_0 <- function(this) {
        return(this$characterSet)
}
JR.defineMethod(GenericOperatingSystem.jclass, "jm_getCharacterSet_0", GenericOperatingSystem.jvm_getCharacterSet_0)

GenericOperatingSystem.jvm_isOverScan_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(GenericOperatingSystem.jclass, "jm_isOverScan_0", GenericOperatingSystem.jvm_isOverScan_0)

GenericOperatingSystem.jvm_getOverScanXPercent_0 <- function(this) {
        return(100)
}
JR.defineMethod(GenericOperatingSystem.jclass, "jm_getOverScanXPercent_0", GenericOperatingSystem.jvm_getOverScanXPercent_0)

GenericOperatingSystem.jvm_getOverScanYPercent_0 <- function(this) {
        return(100)
}
JR.defineMethod(GenericOperatingSystem.jclass, "jm_getOverScanYPercent_0", GenericOperatingSystem.jvm_getOverScanYPercent_0)

GenericOperatingSystem.jvm_isScalable_0 <- function(this) {
        return(this$scalable)
}
JR.defineMethod(GenericOperatingSystem.jclass, "jm_isScalable_0", GenericOperatingSystem.jvm_isScalable_0)

GenericOperatingSystem.jvm_isAutoHide_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(GenericOperatingSystem.jclass, "jm_isAutoHide_0", GenericOperatingSystem.jvm_isAutoHide_0)

GenericOperatingSystem.jvm_toString_0 <- function(this) {
        NEW_LINE <- JR.get(CommonSeps.jm_getInstance_0(), "NEW_LINE")
        osBuffer <- StringMaker.jnew_0()
        JR.send(osBuffer, "jm_append_1", "Operating System Info: \n")
        JR.send(osBuffer, "jm_append_1", JR.send(this, "jm_getName_0"))
        JR.send(osBuffer, "jm_append_1", NEW_LINE)
        JR.send(osBuffer, "jm_append_1", JR.send(this, "jm_getArch_0"))
        JR.send(osBuffer, "jm_append_1", NEW_LINE)
        JR.send(osBuffer, "jm_append_1", JR.send(this, "jm_getVersion_0"))
        JR.send(osBuffer, "jm_append_1", NEW_LINE)
        JR.send(osBuffer, "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", JR.send(this, "jm_getCharacterSet_0")))
        JR.send(osBuffer, "jm_append_1", NEW_LINE)
        return(JR.toString(osBuffer))
}
JR.defineMethod(GenericOperatingSystem.jclass, "jm_toString_0", GenericOperatingSystem.jvm_toString_0)



