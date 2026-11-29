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
# package org.allbinary.logic.system.security

AbKeys.jclass <- JR.newClass("AbKeys", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
AbKeys.jcell_instance <- NULL
AbKeys.jclinitDone <- FALSE
AbKeys.jclinit <- function() {
    if (!AbKeys.jclinitDone) {
        AbKeys.jclinitDone <<- TRUE
        AbKeys.jcell_instance <<- AbKeys.jnew_0()
    }
    invisible(NULL)
}
AbKeys.jstatic_instance <- function() { AbKeys.jclinit(); AbKeys.jcell_instance }
AbKeys.jsetstatic_instance <- function(jvalue) { AbKeys.jclinit(); AbKeys.jcell_instance <<- jvalue; invisible(jvalue) }

AbKeys.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

AbKeys.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AbKeys.jfields(this)
    invisible(this)
}
AbKeys.jnew_0 <- function() { this <- JR.newObject(AbKeys.jclass); AbKeys.jinit_0(this); this }

AbKeys.jm_getInstance_0 <- function() {
        return(AbKeys.jstatic_instance())
}

AbKeys.jvm_getKey_2 <- function(this, abeClientInformation, keyName) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.concat("Getting Key: ", JR.str(keyName)), this, "getKey")
            if (JR.compareTo(keyName, "DirectX 8") == 0 || JR.compareTo(keyName, "DirectX") == 0 || JR.compareTo(keyName, "Low Level") == 0 || JR.compareTo(keyName, "System Drivers") == 0) {
                return("Temp For Input Library")
            }
            return(JR.send(JR.send(AbeLicenseInterfaceFactory.jm_getInstance_0(), "jm_getLicenseInstance_1", abeClientInformation), "jm_getKey_1", keyName))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, LicensingException.jclass)) {
                e <- jcaught1
            JR.throw(e)
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", "Licensing Failure", this, "getKey()", e)
            JR.throw(LicensingException.jnew_1("Unknown License Failure"))
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AbKeys.jclass, "jm_getKey_2", AbKeys.jvm_getKey_2)



