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

# This is the information sent to the license server
AbeClientInformation.jclass <- JR.newClass("AbeClientInformation", function() ClientInformation.jclass, function() list(),
    list(logUtil = NULL), FALSE)
AbeClientInformation.jclinitDone <- FALSE
AbeClientInformation.jclinit <- function() {
    if (!AbeClientInformation.jclinitDone) {
        AbeClientInformation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AbeClientInformation.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

AbeClientInformation.jinit_4 <- function(this, name, version, specialName, shortName) {
        ClientInformation.jinit_4(this, name, version, specialName, shortName)
        AbeClientInformation.jfields(this)
    invisible(this)
}
AbeClientInformation.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(AbeClientInformation.jclass); AbeClientInformation.jinit_4(this, jp1, jp2, jp3, jp4); this }

AbeClientInformation.jvm_init_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this, "jm_setOperatingSystemInterface_1", JR.send(OperatingSystemFactory.jm_getInstance_0(), "jm_getOperatingSystemInstance_0"))
            licenseInitInfo <- JR.send(LicenseInitInfoUtil.jm_getInstance_0(), "jm_read_0")
            JR.send(this, "jm_setLicenseId_1", JR.send(licenseInitInfo, "jm_getLicenseId_0"))
            JR.send(this, "jm_setLicenseServers_1", JR.send(licenseInitInfo, "jm_getServerList_0"))
            stringValidationUtil <- StringValidationUtil.jm_getInstance_0()
            if (JR.send(stringValidationUtil, "jm_isEmpty_1", JR.send(this, "jm_getLicenseId_0"))) {
                NONE <- "No License Id"
                JR.send(this, "jm_setLicenseId_1", NONE)
            }
            commonStrings <- CommonStrings.jm_getInstance_0()
            PreLogUtil.jm_put_3(JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Special Name: "), "jm_append_1", JR.send(this, "jm_getSpecialName_0"))), this, JR.get(commonStrings, "CONSTRUCTOR"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            logUtil <- LogUtil.jm_getInstance_0()
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "CONSTRUCTOR"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AbeClientInformation.jclass, "jm_init_0", AbeClientInformation.jvm_init_0)



