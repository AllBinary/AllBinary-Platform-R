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

FtpConfigurationMapping.jclass <- JR.newClass("FtpConfigurationMapping", function() JObject.jclass, function() list(TableMappingInterface.jclass),
    list(ftpConfigurationInterface = NULL), FALSE)
FtpConfigurationMapping.jclinitDone <- FALSE
FtpConfigurationMapping.jclinit <- function() {
    if (!FtpConfigurationMapping.jclinitDone) {
        FtpConfigurationMapping.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

FtpConfigurationMapping.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

FtpConfigurationMapping.jinit_1 <- function(this, ftpConfigurationInterface) {
    JObject.jinit_0(this)
    FtpConfigurationMapping.jfields(this)
        this$ftpConfigurationInterface <- ftpConfigurationInterface
    invisible(this)
}
FtpConfigurationMapping.jnew_1 <- function(jp1) { this <- JR.newObject(FtpConfigurationMapping.jclass); FtpConfigurationMapping.jinit_1(this, jp1); this }

FtpConfigurationMapping.jvm_toHashMap_0 <- function(this) {
        hashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(hashMap, "jm_put_2", FtpConfigurationData.jstatic_SERVER(), JR.send(this$ftpConfigurationInterface, "jm_getServer_0"))
        JR.send(hashMap, "jm_put_2", FtpConfigurationData.jstatic_USERNAME(), JR.send(this$ftpConfigurationInterface, "jm_getUserName_0"))
        JR.send(hashMap, "jm_put_2", FtpConfigurationData.jstatic_PASSWORD(), JR.send(this$ftpConfigurationInterface, "jm_getPassword_0"))
        JR.send(hashMap, "jm_put_2", FtpConfigurationData.jstatic_PATH(), JR.send(this$ftpConfigurationInterface, "jm_getPath_0"))
        return(hashMap)
}
JR.defineMethod(FtpConfigurationMapping.jclass, "jm_toHashMap_0", FtpConfigurationMapping.jvm_toHashMap_0)

FtpConfigurationMapping.jvm_getKey_0 <- function(this) {
        return(FtpConfigurationData.jstatic_NAME())
}
JR.defineMethod(FtpConfigurationMapping.jclass, "jm_getKey_0", FtpConfigurationMapping.jvm_getKey_0)

FtpConfigurationMapping.jvm_toVector_0 <- function(this) {
        vector <- BasicArrayListD.jnew_0()
        JR.send(vector, "jm_add_1", JR.send(this$ftpConfigurationInterface, "jm_getServer_0"))
        JR.send(vector, "jm_add_1", JR.send(this$ftpConfigurationInterface, "jm_getUserName_0"))
        JR.send(vector, "jm_add_1", JR.send(this$ftpConfigurationInterface, "jm_getPassword_0"))
        JR.send(vector, "jm_add_1", JR.send(this$ftpConfigurationInterface, "jm_getPath_0"))
        return(vector)
}
JR.defineMethod(FtpConfigurationMapping.jclass, "jm_toVector_0", FtpConfigurationMapping.jvm_toVector_0)



