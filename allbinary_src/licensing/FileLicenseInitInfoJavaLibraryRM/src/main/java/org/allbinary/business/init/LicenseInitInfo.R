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
# package org.allbinary.business.init

LicenseInitInfo.jclass <- JR.newClass("LicenseInitInfo", function() JObject.jclass, function() list(),
    list(id = NULL, serverVector = NULL), FALSE)
LicenseInitInfo.jclinitDone <- FALSE
LicenseInitInfo.jclinit <- function() {
    if (!LicenseInitInfo.jclinitDone) {
        LicenseInitInfo.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

LicenseInitInfo.jfields <- function(this) {
    this$id <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
    this$serverVector <- BasicArrayListD.jnew_0()
    invisible(NULL)
}

LicenseInitInfo.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LicenseInitInfo.jfields(this)
    invisible(this)
}
LicenseInitInfo.jnew_0 <- function() { this <- JR.newObject(LicenseInitInfo.jclass); LicenseInitInfo.jinit_0(this); this }

LicenseInitInfo.jvm_getLicenseId_0 <- function(this) {
        return(this$id)
}
JR.defineMethod(LicenseInitInfo.jclass, "jm_getLicenseId_0", LicenseInitInfo.jvm_getLicenseId_0)

LicenseInitInfo.jvm_getServer_1 <- function(this, index) {
        return(JR.aget(JR.get(this$serverVector, "objectArray"), index))
}
JR.defineMethod(LicenseInitInfo.jclass, "jm_getServer_1", LicenseInitInfo.jvm_getServer_1)

LicenseInitInfo.jvm_getNumberOfServers_0 <- function(this) {
        return(JR.send(this$serverVector, "jm_size_0"))
}
JR.defineMethod(LicenseInitInfo.jclass, "jm_getNumberOfServers_0", LicenseInitInfo.jvm_getNumberOfServers_0)

LicenseInitInfo.jvm_setLicenseId_1 <- function(this, value) {
        this$id <- value
}
JR.defineMethod(LicenseInitInfo.jclass, "jm_setLicenseId_1", LicenseInitInfo.jvm_setLicenseId_1)

LicenseInitInfo.jvm_clearServers_0 <- function(this) {
        this$serverVector <- BasicArrayListD.jnew_0()
}
JR.defineMethod(LicenseInitInfo.jclass, "jm_clearServers_0", LicenseInitInfo.jvm_clearServers_0)

LicenseInitInfo.jvm_setServer_2 <- function(this, value, index) {
        JR.send(this$serverVector, "jm_addAt_2", index, value)
}
JR.defineMethod(LicenseInitInfo.jclass, "jm_setServer_2", LicenseInitInfo.jvm_setServer_2)

LicenseInitInfo.jvm_addServer_1 <- function(this, value) {
        JR.send(this$serverVector, "jm_add_1", value)
}
JR.defineMethod(LicenseInitInfo.jclass, "jm_addServer_1", LicenseInitInfo.jvm_addServer_1)

LicenseInitInfo.jvm_getServerList_0 <- function(this) {
        return(this$serverVector)
}
JR.defineMethod(LicenseInitInfo.jclass, "jm_getServerList_0", LicenseInitInfo.jvm_getServerList_0)

LicenseInitInfo.jvm_setServerList_1 <- function(this, servers) {
        if (JR.same(DebugFactory.jm_getInstance_0(), NoDebug.jm_getInstance_0())) {
            this$serverVector <- servers
        }
}
JR.defineMethod(LicenseInitInfo.jclass, "jm_setServerList_1", LicenseInitInfo.jvm_setServerList_1)



