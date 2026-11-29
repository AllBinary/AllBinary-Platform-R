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
# package org.allbinary.logic.communication.ftp.configuration

FtpConfiguration.jclass <- JR.newClass("FtpConfiguration", function() JObject.jclass, function() list(FtpConfigurationInterface.jclass),
    list(ftpServer = NULL, ftpPath = NULL, ftpUserName = NULL, ftpPassword = NULL), FALSE)
FtpConfiguration.jclinitDone <- FALSE
FtpConfiguration.jclinit <- function() {
    if (!FtpConfiguration.jclinitDone) {
        FtpConfiguration.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

FtpConfiguration.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

FtpConfiguration.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    FtpConfiguration.jfields(this)
    invisible(this)
}
FtpConfiguration.jnew_0 <- function() { this <- JR.newObject(FtpConfiguration.jclass); FtpConfiguration.jinit_0(this); this }

FtpConfiguration.jinit_1 <- function(this, hashMap) {
    JObject.jinit_0(this)
    FtpConfiguration.jfields(this)
        this$ftpServer <- JR.send(hashMap, "jm_get_1", FtpConfigurationData.jstatic_SERVER())
        this$ftpPath <- JR.send(hashMap, "jm_get_1", FtpConfigurationData.jstatic_PATH())
        this$ftpUserName <- JR.send(hashMap, "jm_get_1", FtpConfigurationData.jstatic_USERNAME())
        this$ftpPassword <- JR.send(hashMap, "jm_get_1", FtpConfigurationData.jstatic_PASSWORD())
    invisible(this)
}
FtpConfiguration.jnew_1 <- function(jp1) { this <- JR.newObject(FtpConfiguration.jclass); FtpConfiguration.jinit_1(this, jp1); this }

FtpConfiguration.jvm_getServer_0 <- function(this) {
        return(this$ftpServer)
}
JR.defineMethod(FtpConfiguration.jclass, "jm_getServer_0", FtpConfiguration.jvm_getServer_0)

FtpConfiguration.jvm_getPath_0 <- function(this) {
        return(this$ftpPath)
}
JR.defineMethod(FtpConfiguration.jclass, "jm_getPath_0", FtpConfiguration.jvm_getPath_0)

FtpConfiguration.jvm_getUserName_0 <- function(this) {
        return(this$ftpUserName)
}
JR.defineMethod(FtpConfiguration.jclass, "jm_getUserName_0", FtpConfiguration.jvm_getUserName_0)

FtpConfiguration.jvm_getPassword_0 <- function(this) {
        return(this$ftpPassword)
}
JR.defineMethod(FtpConfiguration.jclass, "jm_getPassword_0", FtpConfiguration.jvm_getPassword_0)

FtpConfiguration.jvm_setServer_1 <- function(this, value) {
        this$ftpServer <- value
}
JR.defineMethod(FtpConfiguration.jclass, "jm_setServer_1", FtpConfiguration.jvm_setServer_1)

FtpConfiguration.jvm_setPath_1 <- function(this, value) {
        this$ftpPath <- value
}
JR.defineMethod(FtpConfiguration.jclass, "jm_setPath_1", FtpConfiguration.jvm_setPath_1)

FtpConfiguration.jvm_setUserName_1 <- function(this, value) {
        this$ftpUserName <- value
}
JR.defineMethod(FtpConfiguration.jclass, "jm_setUserName_1", FtpConfiguration.jvm_setUserName_1)

FtpConfiguration.jvm_setPassword_1 <- function(this, value) {
        this$ftpPassword <- value
}
JR.defineMethod(FtpConfiguration.jclass, "jm_setPassword_1", FtpConfiguration.jvm_setPassword_1)



