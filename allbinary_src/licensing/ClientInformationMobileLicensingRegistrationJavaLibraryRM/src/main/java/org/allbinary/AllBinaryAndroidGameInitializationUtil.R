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
# package org.allbinary

AllBinaryAndroidGameInitializationUtil.jclass <- JR.newClass("AllBinaryAndroidGameInitializationUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
AllBinaryAndroidGameInitializationUtil.jclinitDone <- FALSE
AllBinaryAndroidGameInitializationUtil.jclinit <- function() {
    if (!AllBinaryAndroidGameInitializationUtil.jclinitDone) {
        AllBinaryAndroidGameInitializationUtil.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AllBinaryAndroidGameInitializationUtil.jfields <- function(this) {
    invisible(NULL)
}
AllBinaryAndroidGameInitializationUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AllBinaryAndroidGameInitializationUtil.jfields(this)
    invisible(this)
}
AllBinaryAndroidGameInitializationUtil.jnew_0 <- function() { this <- JR.newObject(AllBinaryAndroidGameInitializationUtil.jclass); AllBinaryAndroidGameInitializationUtil.jinit_0(this); this }

AllBinaryAndroidGameInitializationUtil.jm_init_0 <- function() {
        resourceUtil <- ResourceUtil.jm_getInstance_0()
        androidResources <- AndroidResources.jm_getInstance_0()
        licenseInitInfoUtil <- LicenseInitInfoUtil.jm_getInstance_0()
        JR.send(resourceUtil, "jm_addResource_2", JR.get(licenseInitInfoUtil, "INITFILENAME"), Integer.jm_valueOf_1(JR.get(JR.get(androidResources, "raw"), "licenseinitdata")))
        JR.send(resourceUtil, "jm_addResource_2", JR.get(PartnerIdentifierFileUtil.jm_getInstance_0(), "FILE_NAME"), Integer.jm_valueOf_1(JR.get(JR.get(androidResources, "raw"), "partner")))
        JR.send(resourceUtil, "jm_addResource_2", JR.get(licenseInitInfoUtil, "ABOUT"), Integer.jm_valueOf_1(JR.get(JR.get(androidResources, "raw"), "about")))
}



