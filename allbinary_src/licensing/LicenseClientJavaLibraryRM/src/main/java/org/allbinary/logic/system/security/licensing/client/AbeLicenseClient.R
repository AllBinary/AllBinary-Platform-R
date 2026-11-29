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
# package org.allbinary.logic.system.security.licensing.client

AbeLicenseClient.jclass <- JR.newClass("AbeLicenseClient", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, MINSERVERS = 0), FALSE)
AbeLicenseClient.jclinitDone <- FALSE
AbeLicenseClient.jclinit <- function() {
    if (!AbeLicenseClient.jclinitDone) {
        AbeLicenseClient.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AbeLicenseClient.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$MINSERVERS <- 3
    invisible(NULL)
}

AbeLicenseClient.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AbeLicenseClient.jfields(this)
    invisible(this)
}
AbeLicenseClient.jnew_0 <- function() { this <- JR.newObject(AbeLicenseClient.jclass); AbeLicenseClient.jinit_0(this); this }

AbeLicenseClient.jvm_get_1 <- function(this, abeClientInformation) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "GET"))
            xmlRpcAbeLicenseClient <- XmlRpcAbeLicenseRetrievalClient.jnew_1(abeClientInformation)
            abeLicenseInterface <- JR.send(xmlRpcAbeLicenseClient, "jm_get_1", NULL)
            licenseId <- JR.send(abeLicenseInterface, "jm_getLicenseId_0")
            servers <- JR.send(abeLicenseInterface, "jm_getServers_0")
            isNewLicenseId <- FALSE
            isBetterServerList <- FALSE
            stringValidationUtil <- StringValidationUtil.jm_getInstance_0()
            if (JR.send(stringValidationUtil, "jm_isEmpty_1", JR.send(abeClientInformation, "jm_getLicenseId_0")) && !JR.send(abeClientInformation, "jm_isSameId_1", licenseId)) {
                isNewLicenseId <- TRUE
            }
            if (JR.send(servers, "jm_size_0") >= this$MINSERVERS && JR.send(abeClientInformation, "jm_isLargerOrDifferentServerList_1", servers)) {
                isBetterServerList <- TRUE
            }
            if (isBetterServerList || isNewLicenseId) {
                initInfo <- JR.send(LicenseInitInfoUtil.jm_getInstance_0(), "jm_read_0")
                JR.send(initInfo, "jm_setLicenseId_1", licenseId)
                JR.send(initInfo, "jm_setServerList_1", servers)
                JR.send(LicenseInitInfoUtil.jm_getInstance_0(), "jm_write_1", initInfo)
                JR.send(abeClientInformation, "jm_init_0")
            }
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "END"), this, JR.get(this$commonStrings, "GET"))
            return(abeLicenseInterface)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AbeLicenseClient.jclass, "jm_get_1", AbeLicenseClient.jvm_get_1)



