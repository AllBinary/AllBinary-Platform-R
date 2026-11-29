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

AbeLicenseInterfaceFactory.jclass <- JR.newClass("AbeLicenseInterfaceFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, time = 0, check = FALSE, checkPeriod = 0, abeLicenseInterface = NULL), FALSE)
AbeLicenseInterfaceFactory.jcell_SINGLETON <- NULL
AbeLicenseInterfaceFactory.jclinitDone <- FALSE
AbeLicenseInterfaceFactory.jclinit <- function() {
    if (!AbeLicenseInterfaceFactory.jclinitDone) {
        AbeLicenseInterfaceFactory.jclinitDone <<- TRUE
        AbeLicenseInterfaceFactory.jcell_SINGLETON <<- AbeLicenseInterfaceFactory.jnew_0()
    }
    invisible(NULL)
}
AbeLicenseInterfaceFactory.jstatic_SINGLETON <- function() { AbeLicenseInterfaceFactory.jclinit(); AbeLicenseInterfaceFactory.jcell_SINGLETON }
AbeLicenseInterfaceFactory.jsetstatic_SINGLETON <- function(jvalue) { AbeLicenseInterfaceFactory.jclinit(); AbeLicenseInterfaceFactory.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

AbeLicenseInterfaceFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$time <- 0
    this$check <- FALSE
    this$checkPeriod <- 36000000
    this$abeLicenseInterface <- NULL
    invisible(NULL)
}

AbeLicenseInterfaceFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AbeLicenseInterfaceFactory.jfields(this)
    invisible(this)
}
AbeLicenseInterfaceFactory.jnew_0 <- function() { this <- JR.newObject(AbeLicenseInterfaceFactory.jclass); AbeLicenseInterfaceFactory.jinit_0(this); this }

AbeLicenseInterfaceFactory.jm_getInstance_0 <- function() {
        return(AbeLicenseInterfaceFactory.jstatic_SINGLETON())
}

AbeLicenseInterfaceFactory.jvm_getLicenseInstance_1 <- function(this, abeClientInformation) {
        if (JR.send(this, "jm_isTimeToGetKey_0")) {
            return(JR.send(this, "jm_get_1", abeClientInformation))
        } else {
            return(this$abeLicenseInterface)
        }
}
JR.defineMethod(AbeLicenseInterfaceFactory.jclass, "jm_getLicenseInstance_1", AbeLicenseInterfaceFactory.jvm_getLicenseInstance_1)

AbeLicenseInterfaceFactory.jvm_get_1 <- function(this, abeClientInformation) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", "Getting Keys", this, JR.get(this$commonStrings, "GET"))
            this$abeLicenseInterface <- AbeNoLicense.jm_getInstance_0()
            licenseClient <- AbeLicenseClient.jnew_0()
            this$abeLicenseInterface <- JR.send(licenseClient, "jm_get_1", abeClientInformation)
            if (!is.null(this$abeLicenseInterface)) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("Default Key: ", JR.str(JR.send(this$abeLicenseInterface, "jm_getKey_1", JR.get(AbeClientInformationData.jm_getInstance_0(), "KEY")))), this, JR.get(this$commonStrings, "GET"))
            }
            return(this$abeLicenseInterface)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, IOException.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", "Licensing IO Error", this, JR.get(this$commonStrings, "GET"), e)
            JR.throw(LicensingException.jnew_1("License Server Connection Error"))
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", "Licensing Failure", this, JR.get(this$commonStrings, "GET"), e)
            JR.throw(LicensingException.jnew_1(JR.concat("Unknown License Failure: ", JR.str(JR.className(this)))))
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AbeLicenseInterfaceFactory.jclass, "jm_get_1", AbeLicenseInterfaceFactory.jvm_get_1)

AbeLicenseInterfaceFactory.jvm_isTimeToGetKey_0 <- function(this) {
        calendar <- Calendar.jm_getInstance_0()
        currentTime <- JR.send(calendar, "jm_getTimeInMillis_0")
        if (is.null(this$abeLicenseInterface) || JR.same(this$abeLicenseInterface, AbeNoLicense.jm_getInstance_0()) || !JR.send(this$abeLicenseInterface, "jm_hasKey_0") || JR.send(this, "jm_isCheck_0") || JR.i64(currentTime - this$checkPeriod) > this$time) {
            this$abeLicenseInterface <- NULL
            this$time <- currentTime
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(AbeLicenseInterfaceFactory.jclass, "jm_isTimeToGetKey_0", AbeLicenseInterfaceFactory.jvm_isTimeToGetKey_0)

AbeLicenseInterfaceFactory.jvm_setCheck_1 <- function(this, check) {
        this$check <- check
}
JR.defineMethod(AbeLicenseInterfaceFactory.jclass, "jm_setCheck_1", AbeLicenseInterfaceFactory.jvm_setCheck_1)

AbeLicenseInterfaceFactory.jvm_isCheck_0 <- function(this) {
        return(this$check)
}
JR.defineMethod(AbeLicenseInterfaceFactory.jclass, "jm_isCheck_0", AbeLicenseInterfaceFactory.jvm_isCheck_0)



