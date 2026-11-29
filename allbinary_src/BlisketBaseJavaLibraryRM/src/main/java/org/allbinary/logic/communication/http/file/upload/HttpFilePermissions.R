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
# package org.allbinary.logic.communication.http.file.upload

HttpFilePermissions.jclass <- JR.newClass("HttpFilePermissions", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, file = NULL, userRoles = NULL), FALSE)
HttpFilePermissions.jclinitDone <- FALSE
HttpFilePermissions.jclinit <- function() {
    if (!HttpFilePermissions.jclinitDone) {
        HttpFilePermissions.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

HttpFilePermissions.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    this$userRoles <- BasicArrayListD.jnew_0()
    invisible(NULL)
}

HttpFilePermissions.jinit_1 <- function(this, fullPath) {
    JObject.jinit_0(this)
    HttpFilePermissions.jfields(this)
        this$file <- AbFile.jm_createAbFileFromAbPath_1(AbPath.jnew_2(JR.send(fullPath, "jm_toFileSystemString_0"), JR.get(FileUploadData.jm_getInstance_0(), "FILE")))
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEWERROR"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("Loading Privileges: ", JR.str(JR.send(fullPath, "jm_toFileSystemString_0"))), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        }
        if (JR.send(this, "jm_isFile_0")) {
            JR.send(this$userRoles, "jm_add_1", JR.get(BasicUserRoleFactory.jm_getInstance_0(), "ADMINISTRATOR"))
        }
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEWERROR"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("User Roles: ", JR.str(this$userRoles)), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        }
    invisible(this)
}
HttpFilePermissions.jnew_1 <- function(jp1) { this <- JR.newObject(HttpFilePermissions.jclass); HttpFilePermissions.jinit_1(this, jp1); this }

HttpFilePermissions.jvm_isFile_0 <- function(this) {
        return(JR.send(this$file, "jm_isFile_0"))
}
JR.defineMethod(HttpFilePermissions.jclass, "jm_isFile_0", HttpFilePermissions.jvm_isFile_0)

HttpFilePermissions.jvm_getUserRoles_0 <- function(this) {
        return(this$userRoles)
}
JR.defineMethod(HttpFilePermissions.jclass, "jm_getUserRoles_0", HttpFilePermissions.jvm_getUserRoles_0)



