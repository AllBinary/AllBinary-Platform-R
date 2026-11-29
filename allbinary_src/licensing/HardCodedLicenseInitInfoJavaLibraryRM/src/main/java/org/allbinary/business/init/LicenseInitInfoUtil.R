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

LicenseInitInfoUtil.jclass <- JR.newClass("LicenseInitInfoUtil", function() JObject.jclass, function() list(),
    list(INITFILENAME = NULL, ABOUT = NULL, PRIVACY_POLICY = NULL, OFFICIAL_ALLBINARY_SERVICES_SERVER = NULL), FALSE)
LicenseInitInfoUtil.jcell_instance <- NULL
LicenseInitInfoUtil.jclinitDone <- FALSE
LicenseInitInfoUtil.jclinit <- function() {
    if (!LicenseInitInfoUtil.jclinitDone) {
        LicenseInitInfoUtil.jclinitDone <<- TRUE
        LicenseInitInfoUtil.jcell_instance <<- LicenseInitInfoUtil.jnew_0()
    }
    invisible(NULL)
}
LicenseInitInfoUtil.jstatic_instance <- function() { LicenseInitInfoUtil.jclinit(); LicenseInitInfoUtil.jcell_instance }
LicenseInitInfoUtil.jsetstatic_instance <- function(jvalue) { LicenseInitInfoUtil.jclinit(); LicenseInitInfoUtil.jcell_instance <<- jvalue; invisible(jvalue) }

LicenseInitInfoUtil.jfields <- function(this) {
    this$INITFILENAME <- "licenseinitdata.dat"
    this$ABOUT <- "about"
    this$PRIVACY_POLICY <- "privacy_policy"
    this$OFFICIAL_ALLBINARY_SERVICES_SERVER <- "https://services.allbinary.com/LicServ/serverssl.php"
    invisible(NULL)
}

LicenseInitInfoUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LicenseInitInfoUtil.jfields(this)
    invisible(this)
}
LicenseInitInfoUtil.jnew_0 <- function() { this <- JR.newObject(LicenseInitInfoUtil.jclass); LicenseInitInfoUtil.jinit_0(this); this }

LicenseInitInfoUtil.jm_getInstance_0 <- function() {
        return(LicenseInitInfoUtil.jstatic_instance())
}

LicenseInitInfoUtil.jvm_setFilePath_1 <- function(this, filePath) {
}
JR.defineMethod(LicenseInitInfoUtil.jclass, "jm_setFilePath_1", LicenseInitInfoUtil.jvm_setFilePath_1)

LicenseInitInfoUtil.jvm_write_1 <- function(this, initData) {
}
JR.defineMethod(LicenseInitInfoUtil.jclass, "jm_write_1", LicenseInitInfoUtil.jvm_write_1)

LicenseInitInfoUtil.jvm_read_0 <- function(this) {
        return(JR.send(this, "jm_readAgain_1", 0))
}
JR.defineMethod(LicenseInitInfoUtil.jclass, "jm_read_0", LicenseInitInfoUtil.jvm_read_0)

LicenseInitInfoUtil.jvm_readAgain_1 <- function(this, initializeCounter) {
        licenseInitInfo <- LicenseInitInfo.jnew_0()
        JR.send(licenseInitInfo, "jm_clearServers_0")
        JR.send(licenseInitInfo, "jm_addServer_1", this$OFFICIAL_ALLBINARY_SERVICES_SERVER)
        return(licenseInitInfo)
}
JR.defineMethod(LicenseInitInfoUtil.jclass, "jm_readAgain_1", LicenseInitInfoUtil.jvm_readAgain_1)



