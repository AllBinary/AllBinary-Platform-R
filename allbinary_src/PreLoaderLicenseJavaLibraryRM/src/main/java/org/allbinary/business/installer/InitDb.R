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
# package org.allbinary.business.installer

#Warning you must have sql root access
InitDb.jclass <- JR.newClass("InitDb", function() JObject.jclass, function() list(),
    list(anyType = NULL, METHOD_CALL_GET_HOST_NAME = NULL, METHOD_CALL_ADD_USERS = NULL, METHOD_CALL_ADD_DATABASES = NULL, METHOD_CALL_ADD_TABLES = NULL, METHOD_CALL_TEMP_MAIN_PATH = NULL, METHOD_CALL_MAIN_PATH = NULL), FALSE)
InitDb.jclinitDone <- FALSE
InitDb.jclinit <- function() {
    if (!InitDb.jclinitDone) {
        InitDb.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

InitDb.jfields <- function(this) {
    invisible(NULL)
    this$METHOD_CALL_GET_HOST_NAME <- "getHostName"
    this$METHOD_CALL_ADD_USERS <- "addUsers"
    this$METHOD_CALL_ADD_DATABASES <- "addDatabases"
    this$METHOD_CALL_ADD_TABLES <- "addTables"
    this$METHOD_CALL_TEMP_MAIN_PATH <- "useTemporaryMainPath"
    this$METHOD_CALL_MAIN_PATH <- "useNormalMainPath"
    invisible(NULL)
}

InitDb.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    InitDb.jfields(this)
    invisible(this)
}
InitDb.jnew_0 <- function() { this <- JR.newObject(InitDb.jclass); InitDb.jinit_0(this); this }

InitDb.jinit_1 <- function(this, dbConnectionInfo) {
    JObject.jinit_0(this)
    InitDb.jfields(this)
    invisible(this)
}
InitDb.jnew_1 <- function(jp1) { this <- JR.newObject(InitDb.jclass); InitDb.jinit_1(this, jp1); this }

InitDb.jvm_setHelper_1 <- function(this, anyType) {
        this$anyType <- anyType
}
JR.defineMethod(InitDb.jclass, "jm_setHelper_1", InitDb.jvm_setHelper_1)

InitDb.jvm_getHelper_0 <- function(this) {
        return(this$anyType)
}
JR.defineMethod(InitDb.jclass, "jm_getHelper_0", InitDb.jvm_getHelper_0)

InitDb.jvm_getHostName_0 <- function(this) {
        jcaught1 <- tryCatch({
            dynamicClass <- JR.className(this$anyType)
            method <- JR.send(dynamicClass, "jm_getMethod_2", this$METHOD_CALL_GET_HOST_NAME, NULL)
            result <- JR.send(method, "jm_invoke_2", this$anyType, NULL)
            return(result)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(InitDb.jclass, "jm_getHostName_0", InitDb.jvm_getHostName_0)

InitDb.jvm_addUsers_0 <- function(this) {
        jcaught1 <- tryCatch({
            dynamicClass <- JR.className(this$anyType)
            method <- JR.send(dynamicClass, "jm_getMethod_2", this$METHOD_CALL_ADD_USERS, NULL)
            result <- JR.send(method, "jm_invoke_2", this$anyType, NULL)
            return(JR.send(result, "jm_booleanValue_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(InitDb.jclass, "jm_addUsers_0", InitDb.jvm_addUsers_0)

InitDb.jvm_addDatabases_0 <- function(this) {
        jcaught1 <- tryCatch({
            dynamicClass <- JR.className(this$anyType)
            method <- JR.send(dynamicClass, "jm_getMethod_2", this$METHOD_CALL_ADD_DATABASES, NULL)
            result <- JR.send(method, "jm_invoke_2", this$anyType, NULL)
            return(JR.send(result, "jm_booleanValue_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(InitDb.jclass, "jm_addDatabases_0", InitDb.jvm_addDatabases_0)

InitDb.jvm_addTables_0 <- function(this) {
        jcaught1 <- tryCatch({
            dynamicClass <- JR.className(this$anyType)
            method <- JR.send(dynamicClass, "jm_getMethod_2", this$METHOD_CALL_ADD_TABLES, NULL)
            result <- JR.send(method, "jm_invoke_2", this$anyType, NULL)
            return(JR.send(result, "jm_booleanValue_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(InitDb.jclass, "jm_addTables_0", InitDb.jvm_addTables_0)

InitDb.jvm_useTemporaryMainPath_0 <- function(this) {
        jcaught1 <- tryCatch({
            dynamicClass <- JR.className(this$anyType)
            method <- JR.send(dynamicClass, "jm_getMethod_2", this$METHOD_CALL_TEMP_MAIN_PATH, NULL)
            result <- JR.send(method, "jm_invoke_2", this$anyType, NULL)
            return(JR.send(result, "jm_booleanValue_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(InitDb.jclass, "jm_useTemporaryMainPath_0", InitDb.jvm_useTemporaryMainPath_0)

InitDb.jvm_useNormalMainPath_0 <- function(this) {
        jcaught1 <- tryCatch({
            dynamicClass <- JR.className(this$anyType)
            method <- JR.send(dynamicClass, "jm_getMethod_2", this$METHOD_CALL_MAIN_PATH, NULL)
            result <- JR.send(method, "jm_invoke_2", this$anyType, NULL)
            return(JR.send(result, "jm_booleanValue_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(InitDb.jclass, "jm_useNormalMainPath_0", InitDb.jvm_useNormalMainPath_0)



