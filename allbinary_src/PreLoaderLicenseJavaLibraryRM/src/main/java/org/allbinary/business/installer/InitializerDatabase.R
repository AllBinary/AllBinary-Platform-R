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

InitializerDatabase.jclass <- JR.newClass("InitializerDatabase", function() JObject.jclass, function() list(),
    list(logUtil = NULL, adminDbUserName = NULL, adminDbPassword = NULL, adminJdbcDriver = NULL, adminSchema = NULL, adminServer = NULL, adminPort = NULL, initDb = NULL), FALSE)
InitializerDatabase.jcell_MAXDB <- 0
InitializerDatabase.jcell_MAX <- 0
InitializerDatabase.jcell_MIN <- 0
InitializerDatabase.jcell_MINPASSWORD <- 0
InitializerDatabase.jclinitDone <- FALSE
InitializerDatabase.jclinit <- function() {
    if (!InitializerDatabase.jclinitDone) {
        InitializerDatabase.jclinitDone <<- TRUE
        InitializerDatabase.jcell_MAXDB <<- 30
        InitializerDatabase.jcell_MAX <<- 16
        InitializerDatabase.jcell_MIN <<- 4
        InitializerDatabase.jcell_MINPASSWORD <<- 0
    }
    invisible(NULL)
}
InitializerDatabase.jstatic_MAXDB <- function() { InitializerDatabase.jclinit(); InitializerDatabase.jcell_MAXDB }
InitializerDatabase.jsetstatic_MAXDB <- function(jvalue) { InitializerDatabase.jclinit(); InitializerDatabase.jcell_MAXDB <<- jvalue; invisible(jvalue) }
InitializerDatabase.jstatic_MAX <- function() { InitializerDatabase.jclinit(); InitializerDatabase.jcell_MAX }
InitializerDatabase.jsetstatic_MAX <- function(jvalue) { InitializerDatabase.jclinit(); InitializerDatabase.jcell_MAX <<- jvalue; invisible(jvalue) }
InitializerDatabase.jstatic_MIN <- function() { InitializerDatabase.jclinit(); InitializerDatabase.jcell_MIN }
InitializerDatabase.jsetstatic_MIN <- function(jvalue) { InitializerDatabase.jclinit(); InitializerDatabase.jcell_MIN <<- jvalue; invisible(jvalue) }
InitializerDatabase.jstatic_MINPASSWORD <- function() { InitializerDatabase.jclinit(); InitializerDatabase.jcell_MINPASSWORD }
InitializerDatabase.jsetstatic_MINPASSWORD <- function(jvalue) { InitializerDatabase.jclinit(); InitializerDatabase.jcell_MINPASSWORD <<- jvalue; invisible(jvalue) }

InitializerDatabase.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

InitializerDatabase.jinit_2 <- function(this, jp1, jp2) {
    invisible(this)
}
InitializerDatabase.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(InitializerDatabase.jclass); InitializerDatabase.jinit_2(this, jp1, jp2); this }

InitializerDatabase.jvm_getFormData_2 <- function(this, abeClientInformation, hashMap) {
        jcaught1 <- tryCatch({
            initializerData <- InitializerData.jm_getInstance_0()
            JR.send(this, "jm_setAdminDbUserName_1", JR.send(hashMap, "jm_get_1", JR.get(initializerData, "DBUSER")))
            JR.send(this, "jm_setAdminDbPassword_1", JR.send(hashMap, "jm_get_1", JR.get(initializerData, "DBPASSWORD")))
            JR.send(this, "jm_setAdminJdbcDriver_1", JR.send(hashMap, "jm_get_1", JR.get(initializerData, "ADMINJDBCDRIVER")))
            JR.send(this, "jm_setAdminSchema_1", JR.send(hashMap, "jm_get_1", JR.get(initializerData, "ADMINSCHEMA")))
            JR.send(this, "jm_setAdminServer_1", JR.send(hashMap, "jm_get_1", JR.get(initializerData, "ADMINSERVER")))
            JR.send(this, "jm_setAdminPort_1", JR.send(hashMap, "jm_get_1", JR.get(initializerData, "ADMINPORT")))
            dbConnectionInfo <- DbConnectionInfo.jnew_0()
            adminDbName <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
            JR.send(dbConnectionInfo, "jm_setJdbcDriver_1", JR.send(this, "jm_getAdminJdbcDriver_0"))
            JR.send(dbConnectionInfo, "jm_setName_1", adminDbName)
            JR.send(dbConnectionInfo, "jm_setUserName_1", JR.send(this, "jm_getAdminDbUserName_0"))
            JR.send(dbConnectionInfo, "jm_setPassword_1", JR.send(this, "jm_getAdminDbPassword_0"))
            JR.send(dbConnectionInfo, "jm_setSchema_1", JR.send(this, "jm_getAdminSchema_0"))
            JR.send(dbConnectionInfo, "jm_setServer_1", JR.send(this, "jm_getAdminServer_0"))
            JR.send(dbConnectionInfo, "jm_setPort_1", JR.send(this, "jm_getAdminPort_0"))
            this$initDb <- DynamicInitDb.jnew_2(abeClientInformation, dbConnectionInfo)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", "Unable to get form data", this, "getFormData()", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(InitializerDatabase.jclass, "jm_getFormData_2", InitializerDatabase.jvm_getFormData_2)

InitializerDatabase.jvm_isJdbcDriverValid_1 <- function(this, jdbcDriverClassPathString) {
        jcaught1 <- tryCatch({
            JR.send(Class.jm_forName_1(jdbcDriverClassPathString), "jm_newInstance_0")
            return(TRUE)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "PRELOADERERROR"))) {
                commonStrings <- CommonStrings.jm_getInstance_0()
                JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "IS_VALID"), e)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(InitializerDatabase.jclass, "jm_isJdbcDriverValid_1", InitializerDatabase.jvm_isJdbcDriverValid_1)

InitializerDatabase.jvm_isValid_0 <- function(this) {
        isValid <- TRUE
        if (!JR.send(this, "jm_isJdbcDriverValid_1", this$adminJdbcDriver)) {
            isValid <- FALSE
        }
        stringValidationUtil <- StringValidationUtil.jm_getInstance_0()
        if (!JR.send(stringValidationUtil, "jm_isValidRequired_3", this$adminDbUserName, InitializerDatabase.jstatic_MIN(), InitializerDatabase.jstatic_MAX())) {
            isValid <- FALSE
        }
        if (!JR.send(stringValidationUtil, "jm_isValidNotRequired_3", this$adminDbPassword, InitializerDatabase.jstatic_MINPASSWORD(), InitializerDatabase.jstatic_MAX())) {
            isValid <- FALSE
        }
        return(isValid)
}
JR.defineMethod(InitializerDatabase.jclass, "jm_isValid_0", InitializerDatabase.jvm_isValid_0)

InitializerDatabase.jvm_getJdbcDriverValidationInfo_1 <- function(this, jdbcDriver) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", "The JDBC driver (")
        JR.send(stringBuffer, "jm_append_1", jdbcDriver)
        JR.send(stringBuffer, "jm_append_1", ") you have provided is not valid.<br/>")
        return(JR.toString(stringBuffer))
}
JR.defineMethod(InitializerDatabase.jclass, "jm_getJdbcDriverValidationInfo_1", InitializerDatabase.jvm_getJdbcDriverValidationInfo_1)

InitializerDatabase.jvm_getInvalidInfo_0 <- function(this) {
        isValid <- TRUE
        isJdbcDriversValid <- TRUE
        stringBuffer <- StringMaker.jnew_0()
        if (!JR.send(this, "jm_isJdbcDriverValid_1", this$adminJdbcDriver)) {
            isJdbcDriversValid <- FALSE
            JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getJdbcDriverValidationInfo_1", JR.send(this, "jm_getAdminJdbcDriver_0")))
        }
        stringValidationUtil <- StringValidationUtil.jm_getInstance_0()
        if (!JR.send(stringValidationUtil, "jm_isValidRequired_3", this$adminDbUserName, InitializerDatabase.jstatic_MIN(), InitializerDatabase.jstatic_MAX())) {
            JR.send(stringBuffer, "jm_append_1", JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat("Admin username should be < ", JR.str(InitializerDatabase.jstatic_MAX()))), " and > ")), JR.str(InitializerDatabase.jstatic_MIN()))), " characters in length.<br />"))
        }
        if (!JR.send(stringValidationUtil, "jm_isValidNotRequired_3", this$adminDbPassword, InitializerDatabase.jstatic_MINPASSWORD(), InitializerDatabase.jstatic_MAX())) {
            JR.send(stringBuffer, "jm_append_1", JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat("Admin password should be < ", JR.str(InitializerDatabase.jstatic_MAX()))), " and > ")), JR.str(InitializerDatabase.jstatic_MINPASSWORD()))), " characters in length.<br />"))
        }
        if (!isJdbcDriversValid) {
            JR.send(stringBuffer, "jm_append_1", JR.send(InitializerData.jm_getInstance_0(), "jm_getJdbcDriverSolutionInfo_0"))
        }
        return(JR.toString(stringBuffer))
}
JR.defineMethod(InitializerDatabase.jclass, "jm_getInvalidInfo_0", InitializerDatabase.jvm_getInvalidInfo_0)

InitializerDatabase.jvm_createUsers_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this$initDb, "jm_addUsers_0")
            return(TRUE)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", "Unable to Create Users", this, "createUsers()", e)
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(InitializerDatabase.jclass, "jm_createUsers_0", InitializerDatabase.jvm_createUsers_0)

InitializerDatabase.jvm_createDatabases_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this$initDb, "jm_addDatabases_0")
            return(TRUE)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", "Unable to Create Databases", this, "createDatabases()", e)
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(InitializerDatabase.jclass, "jm_createDatabases_0", InitializerDatabase.jvm_createDatabases_0)

InitializerDatabase.jvm_createTables_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this$initDb, "jm_addTables_0")
            return(TRUE)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", "Unable to Create Tables", this, "createTables()", e)
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(InitializerDatabase.jclass, "jm_createTables_0", InitializerDatabase.jvm_createTables_0)

InitializerDatabase.jvm_getAdminDbUserName_0 <- function(this) {
        return(this$adminDbUserName)
}
JR.defineMethod(InitializerDatabase.jclass, "jm_getAdminDbUserName_0", InitializerDatabase.jvm_getAdminDbUserName_0)

InitializerDatabase.jvm_setAdminDbUserName_1 <- function(this, adminDbUserName) {
        this$adminDbUserName <- adminDbUserName
}
JR.defineMethod(InitializerDatabase.jclass, "jm_setAdminDbUserName_1", InitializerDatabase.jvm_setAdminDbUserName_1)

InitializerDatabase.jvm_getAdminDbPassword_0 <- function(this) {
        return(this$adminDbPassword)
}
JR.defineMethod(InitializerDatabase.jclass, "jm_getAdminDbPassword_0", InitializerDatabase.jvm_getAdminDbPassword_0)

InitializerDatabase.jvm_setAdminDbPassword_1 <- function(this, adminDbPassword) {
        this$adminDbPassword <- adminDbPassword
}
JR.defineMethod(InitializerDatabase.jclass, "jm_setAdminDbPassword_1", InitializerDatabase.jvm_setAdminDbPassword_1)

InitializerDatabase.jvm_getAdminJdbcDriver_0 <- function(this) {
        return(this$adminJdbcDriver)
}
JR.defineMethod(InitializerDatabase.jclass, "jm_getAdminJdbcDriver_0", InitializerDatabase.jvm_getAdminJdbcDriver_0)

InitializerDatabase.jvm_setAdminJdbcDriver_1 <- function(this, adminJdbcDriver) {
        this$adminJdbcDriver <- adminJdbcDriver
}
JR.defineMethod(InitializerDatabase.jclass, "jm_setAdminJdbcDriver_1", InitializerDatabase.jvm_setAdminJdbcDriver_1)

InitializerDatabase.jvm_getAdminSchema_0 <- function(this) {
        return(this$adminSchema)
}
JR.defineMethod(InitializerDatabase.jclass, "jm_getAdminSchema_0", InitializerDatabase.jvm_getAdminSchema_0)

InitializerDatabase.jvm_setAdminSchema_1 <- function(this, adminSchema) {
        this$adminSchema <- adminSchema
}
JR.defineMethod(InitializerDatabase.jclass, "jm_setAdminSchema_1", InitializerDatabase.jvm_setAdminSchema_1)

InitializerDatabase.jvm_getAdminServer_0 <- function(this) {
        return(this$adminServer)
}
JR.defineMethod(InitializerDatabase.jclass, "jm_getAdminServer_0", InitializerDatabase.jvm_getAdminServer_0)

InitializerDatabase.jvm_setAdminServer_1 <- function(this, adminServer) {
        this$adminServer <- adminServer
}
JR.defineMethod(InitializerDatabase.jclass, "jm_setAdminServer_1", InitializerDatabase.jvm_setAdminServer_1)

InitializerDatabase.jvm_getAdminPort_0 <- function(this) {
        return(this$adminPort)
}
JR.defineMethod(InitializerDatabase.jclass, "jm_getAdminPort_0", InitializerDatabase.jvm_getAdminPort_0)

InitializerDatabase.jvm_setAdminPort_1 <- function(this, adminPort) {
        this$adminPort <- adminPort
}
JR.defineMethod(InitializerDatabase.jclass, "jm_setAdminPort_1", InitializerDatabase.jvm_setAdminPort_1)



