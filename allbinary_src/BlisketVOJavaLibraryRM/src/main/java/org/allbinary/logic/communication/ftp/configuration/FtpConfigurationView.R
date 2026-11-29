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

FtpConfigurationView.jclass <- JR.newClass("FtpConfigurationView", function() JObject.jclass, function() list(DomNodeInterface.jclass),
    list(ftpConfigurationInterface = NULL), FALSE)
FtpConfigurationView.jclinitDone <- FALSE
FtpConfigurationView.jclinit <- function() {
    if (!FtpConfigurationView.jclinitDone) {
        FtpConfigurationView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

FtpConfigurationView.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

FtpConfigurationView.jinit_1 <- function(this, jp1) {
    invisible(this)
}
FtpConfigurationView.jnew_1 <- function(jp1) { this <- JR.newObject(FtpConfigurationView.jclass); FtpConfigurationView.jinit_1(this, jp1); this }

FtpConfigurationView.jvm_toXmlNode_1 <- function(this, document) {
        ftpConfigurationMapping <- FtpConfigurationMapping.jnew_1(JR.send(this, "jm_getFtpConfigurationInterface_0"))
        hashMap <- JR.send(ftpConfigurationMapping, "jm_toHashMap_0")
        node <- ModDomHelper.jm_createNameValueNodes_3(document, FtpConfigurationData.jstatic_NAME(), hashMap)
        return(node)
}
JR.defineMethod(FtpConfigurationView.jclass, "jm_toXmlNode_1", FtpConfigurationView.jvm_toXmlNode_1)

FtpConfigurationView.jvm_getFtpConfigurationInterface_0 <- function(this) {
        return(this$ftpConfigurationInterface)
}
JR.defineMethod(FtpConfigurationView.jclass, "jm_getFtpConfigurationInterface_0", FtpConfigurationView.jvm_getFtpConfigurationInterface_0)

FtpConfigurationView.jvm_setFtpConfigurationInterface_1 <- function(this, ftpConfigurationInterface) {
        this$ftpConfigurationInterface <- ftpConfigurationInterface
}
JR.defineMethod(FtpConfigurationView.jclass, "jm_setFtpConfigurationInterface_1", FtpConfigurationView.jvm_setFtpConfigurationInterface_1)



