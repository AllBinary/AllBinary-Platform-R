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
# package org.allbinary.business.init.db

DbConnectionInfo.jclass <- JR.newClass("DbConnectionInfo", function() JObject.jclass, function() list(DatabaseConnectionInfoInterface.jclass),
    list(jdbcDriver = NULL, name = NULL, userName = NULL, password = NULL, schema = NULL, server = NULL, port = NULL, url = NULL, host = NULL, SCHEMA_SEP = NULL, USER_NAME_KEY = NULL, PASSWORD_KEY = NULL), FALSE)
DbConnectionInfo.jclinitDone <- FALSE
DbConnectionInfo.jclinit <- function() {
    if (!DbConnectionInfo.jclinitDone) {
        DbConnectionInfo.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

DbConnectionInfo.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$SCHEMA_SEP <- "://"
    this$USER_NAME_KEY <- "?user="
    this$PASSWORD_KEY <- "&password="
    invisible(NULL)
}

DbConnectionInfo.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    DbConnectionInfo.jfields(this)
    invisible(this)
}
DbConnectionInfo.jnew_0 <- function() { this <- JR.newObject(DbConnectionInfo.jclass); DbConnectionInfo.jinit_0(this); this }

DbConnectionInfo.jvm_updateUrl_0 <- function(this) {
        JR.send(this, "jm_updateHost_0")
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getHost_0"))
        JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getUserNameKey_0"))
        JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getUserName_0"))
        JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getPasswordKey_0"))
        JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getPassword_0"))
        this$url <- JR.toString(stringBuffer)
}
JR.defineMethod(DbConnectionInfo.jclass, "jm_updateUrl_0", DbConnectionInfo.jvm_updateUrl_0)

DbConnectionInfo.jvm_getUrl_0 <- function(this) {
        return(this$url)
}
JR.defineMethod(DbConnectionInfo.jclass, "jm_getUrl_0", DbConnectionInfo.jvm_getUrl_0)

DbConnectionInfo.jvm_getJdbcDriver_0 <- function(this) {
        return(this$jdbcDriver)
}
JR.defineMethod(DbConnectionInfo.jclass, "jm_getJdbcDriver_0", DbConnectionInfo.jvm_getJdbcDriver_0)

DbConnectionInfo.jvm_getName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(DbConnectionInfo.jclass, "jm_getName_0", DbConnectionInfo.jvm_getName_0)

DbConnectionInfo.jvm_getUserName_0 <- function(this) {
        return(this$userName)
}
JR.defineMethod(DbConnectionInfo.jclass, "jm_getUserName_0", DbConnectionInfo.jvm_getUserName_0)

DbConnectionInfo.jvm_getPassword_0 <- function(this) {
        return(this$password)
}
JR.defineMethod(DbConnectionInfo.jclass, "jm_getPassword_0", DbConnectionInfo.jvm_getPassword_0)

DbConnectionInfo.jvm_updateHost_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getSchema_0"))
        JR.send(stringBuffer, "jm_append_1", this$SCHEMA_SEP)
        JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getServer_0"))
        if (!is.null(JR.send(this, "jm_getPort_0")) && JR.length(JR.send(this, "jm_getPort_0")) > 1) {
            JR.send(stringBuffer, "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "COLON"))
            JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getPort_0"))
        }
        JR.send(stringBuffer, "jm_append_1", JR.get(AbPathData.jm_getInstance_0(), "SEPARATOR"))
        this$host <- JR.toString(stringBuffer)
}
JR.defineMethod(DbConnectionInfo.jclass, "jm_updateHost_0", DbConnectionInfo.jvm_updateHost_0)

DbConnectionInfo.jvm_getHost_0 <- function(this) {
        return(this$host)
}
JR.defineMethod(DbConnectionInfo.jclass, "jm_getHost_0", DbConnectionInfo.jvm_getHost_0)

DbConnectionInfo.jvm_getSchema_0 <- function(this) {
        return(this$schema)
}
JR.defineMethod(DbConnectionInfo.jclass, "jm_getSchema_0", DbConnectionInfo.jvm_getSchema_0)

DbConnectionInfo.jvm_getServer_0 <- function(this) {
        return(this$server)
}
JR.defineMethod(DbConnectionInfo.jclass, "jm_getServer_0", DbConnectionInfo.jvm_getServer_0)

DbConnectionInfo.jvm_getPort_0 <- function(this) {
        return(this$port)
}
JR.defineMethod(DbConnectionInfo.jclass, "jm_getPort_0", DbConnectionInfo.jvm_getPort_0)

DbConnectionInfo.jvm_setJdbcDriver_1 <- function(this, value) {
        this$jdbcDriver <- value
}
JR.defineMethod(DbConnectionInfo.jclass, "jm_setJdbcDriver_1", DbConnectionInfo.jvm_setJdbcDriver_1)

DbConnectionInfo.jvm_setName_1 <- function(this, value) {
        this$name <- value
        JR.send(this, "jm_updateUrl_0")
}
JR.defineMethod(DbConnectionInfo.jclass, "jm_setName_1", DbConnectionInfo.jvm_setName_1)

DbConnectionInfo.jvm_setUserName_1 <- function(this, value) {
        this$userName <- value
        JR.send(this, "jm_updateUrl_0")
}
JR.defineMethod(DbConnectionInfo.jclass, "jm_setUserName_1", DbConnectionInfo.jvm_setUserName_1)

DbConnectionInfo.jvm_setPassword_1 <- function(this, value) {
        this$password <- value
        JR.send(this, "jm_updateUrl_0")
}
JR.defineMethod(DbConnectionInfo.jclass, "jm_setPassword_1", DbConnectionInfo.jvm_setPassword_1)

DbConnectionInfo.jvm_setSchema_1 <- function(this, value) {
        this$schema <- value
        JR.send(this, "jm_updateUrl_0")
}
JR.defineMethod(DbConnectionInfo.jclass, "jm_setSchema_1", DbConnectionInfo.jvm_setSchema_1)

DbConnectionInfo.jvm_setServer_1 <- function(this, value) {
        this$server <- value
        JR.send(this, "jm_updateUrl_0")
}
JR.defineMethod(DbConnectionInfo.jclass, "jm_setServer_1", DbConnectionInfo.jvm_setServer_1)

DbConnectionInfo.jvm_setPort_1 <- function(this, value) {
        this$port <- value
        JR.send(this, "jm_updateUrl_0")
}
JR.defineMethod(DbConnectionInfo.jclass, "jm_setPort_1", DbConnectionInfo.jvm_setPort_1)

DbConnectionInfo.jvm_getUserNameKey_0 <- function(this) {
        return(this$USER_NAME_KEY)
}
JR.defineMethod(DbConnectionInfo.jclass, "jm_getUserNameKey_0", DbConnectionInfo.jvm_getUserNameKey_0)

DbConnectionInfo.jvm_getPasswordKey_0 <- function(this) {
        return(this$PASSWORD_KEY)
}
JR.defineMethod(DbConnectionInfo.jclass, "jm_getPasswordKey_0", DbConnectionInfo.jvm_getPasswordKey_0)



