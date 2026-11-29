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

Initializer.jclass <- JR.newClass("Initializer", function() JObject.jclass, function() list(),
    list(logUtil = NULL, userJdbcDriver = NULL, userName = NULL, userUserName = NULL, userPassword = NULL, userSchema = NULL, userServer = NULL, userPort = NULL, historyJdbcDriver = NULL, historyName = NULL, historyUserName = NULL, historyPassword = NULL, historySchema = NULL, historyServer = NULL, historyPort = NULL, logJdbcDriver = NULL, logName = NULL, logUserName = NULL, logPassword = NULL, logSchema = NULL, logServer = NULL, logPort = NULL, inventoryJdbcDriver = NULL, inventoryName = NULL, inventoryUserName = NULL, inventoryPassword = NULL, inventorySchema = NULL, inventoryServer = NULL, inventoryPort = NULL, staticPagesJdbcDriver = NULL, staticPagesName = NULL, staticPagesUserName = NULL, staticPagesPassword = NULL, staticPagesSchema = NULL, staticPagesServer = NULL, staticPagesPort = NULL), FALSE)
Initializer.jcell_MAXDB <- 0
Initializer.jcell_MAX <- 0
Initializer.jcell_MIN <- 0
Initializer.jcell_MINPASSWORD <- 0
Initializer.jclinitDone <- FALSE
Initializer.jclinit <- function() {
    if (!Initializer.jclinitDone) {
        Initializer.jclinitDone <<- TRUE
        Initializer.jcell_MAXDB <<- 30
        Initializer.jcell_MAX <<- 16
        Initializer.jcell_MIN <<- 4
        Initializer.jcell_MINPASSWORD <<- 0
    }
    invisible(NULL)
}
Initializer.jstatic_MAXDB <- function() { Initializer.jclinit(); Initializer.jcell_MAXDB }
Initializer.jsetstatic_MAXDB <- function(jvalue) { Initializer.jclinit(); Initializer.jcell_MAXDB <<- jvalue; invisible(jvalue) }
Initializer.jstatic_MAX <- function() { Initializer.jclinit(); Initializer.jcell_MAX }
Initializer.jsetstatic_MAX <- function(jvalue) { Initializer.jclinit(); Initializer.jcell_MAX <<- jvalue; invisible(jvalue) }
Initializer.jstatic_MIN <- function() { Initializer.jclinit(); Initializer.jcell_MIN }
Initializer.jsetstatic_MIN <- function(jvalue) { Initializer.jclinit(); Initializer.jcell_MIN <<- jvalue; invisible(jvalue) }
Initializer.jstatic_MINPASSWORD <- function() { Initializer.jclinit(); Initializer.jcell_MINPASSWORD }
Initializer.jsetstatic_MINPASSWORD <- function(jvalue) { Initializer.jclinit(); Initializer.jcell_MINPASSWORD <<- jvalue; invisible(jvalue) }

Initializer.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

Initializer.jinit_1 <- function(this, jp1) {
    invisible(this)
}
Initializer.jnew_1 <- function(jp1) { this <- JR.newObject(Initializer.jclass); Initializer.jinit_1(this, jp1); this }

Initializer.jvm_getFormData_1 <- function(this, hashMap) {
        jcaught1 <- tryCatch({
            initializerData <- InitializerData.jm_getInstance_0()
            this$userJdbcDriver <- JR.send(hashMap, "jm_get_1", JR.get(initializerData, "CUSTOMERJDBCDRIVER"))
            this$userName <- JR.send(hashMap, "jm_get_1", JR.get(initializerData, "CUSTOMERNAME"))
            this$userUserName <- JR.send(hashMap, "jm_get_1", JR.get(initializerData, "CUSTOMERUSERNAME"))
            this$userPassword <- JR.send(hashMap, "jm_get_1", JR.get(initializerData, "CUSTOMERPASSWORD"))
            this$userSchema <- JR.send(hashMap, "jm_get_1", JR.get(initializerData, "CUSTOMERSCHEMA"))
            this$userServer <- JR.send(hashMap, "jm_get_1", JR.get(initializerData, "CUSTOMERSERVER"))
            this$userPort <- JR.send(hashMap, "jm_get_1", JR.get(initializerData, "CUSTOMERPORT"))
            this$historyJdbcDriver <- JR.send(hashMap, "jm_get_1", JR.get(initializerData, "HISTORYJDBCDRIVER"))
            this$historyName <- JR.send(hashMap, "jm_get_1", JR.get(initializerData, "HISTORYNAME"))
            this$historyUserName <- JR.send(hashMap, "jm_get_1", JR.get(initializerData, "HISTORYUSERNAME"))
            this$historyPassword <- JR.send(hashMap, "jm_get_1", JR.get(initializerData, "HISTORYPASSWORD"))
            this$historySchema <- JR.send(hashMap, "jm_get_1", JR.get(initializerData, "HISTORYSCHEMA"))
            this$historyServer <- JR.send(hashMap, "jm_get_1", JR.get(initializerData, "HISTORYSERVER"))
            this$historyPort <- JR.send(hashMap, "jm_get_1", JR.get(initializerData, "HISTORYPORT"))
            this$logJdbcDriver <- JR.send(hashMap, "jm_get_1", JR.get(initializerData, "LOGJDBCDRIVER"))
            this$logName <- JR.send(hashMap, "jm_get_1", JR.get(initializerData, "LOGNAME"))
            this$logUserName <- JR.send(hashMap, "jm_get_1", JR.get(initializerData, "LOGUSERNAME"))
            this$logPassword <- JR.send(hashMap, "jm_get_1", JR.get(initializerData, "LOGPASSWORD"))
            this$logSchema <- JR.send(hashMap, "jm_get_1", JR.get(initializerData, "LOGSCHEMA"))
            this$logServer <- JR.send(hashMap, "jm_get_1", JR.get(initializerData, "LOGSERVER"))
            this$logPort <- JR.send(hashMap, "jm_get_1", JR.get(initializerData, "LOGPORT"))
            this$inventoryJdbcDriver <- JR.send(hashMap, "jm_get_1", JR.get(initializerData, "INVENTORYJDBCDRIVER"))
            this$inventoryName <- JR.send(hashMap, "jm_get_1", JR.get(initializerData, "INVENTORYNAME"))
            this$inventoryUserName <- JR.send(hashMap, "jm_get_1", JR.get(initializerData, "INVENTORYUSERNAME"))
            this$inventoryPassword <- JR.send(hashMap, "jm_get_1", JR.get(initializerData, "INVENTORYPASSWORD"))
            this$inventorySchema <- JR.send(hashMap, "jm_get_1", JR.get(initializerData, "INVENTORYSCHEMA"))
            this$inventoryServer <- JR.send(hashMap, "jm_get_1", JR.get(initializerData, "INVENTORYSERVER"))
            this$inventoryPort <- JR.send(hashMap, "jm_get_1", JR.get(initializerData, "INVENTORYPORT"))
            this$staticPagesJdbcDriver <- JR.send(hashMap, "jm_get_1", JR.get(initializerData, "STATICPAGESJDBCDRIVER"))
            this$staticPagesName <- JR.send(hashMap, "jm_get_1", JR.get(initializerData, "STATICPAGESNAME"))
            this$staticPagesUserName <- JR.send(hashMap, "jm_get_1", JR.get(initializerData, "STATICPAGESUSERNAME"))
            this$staticPagesPassword <- JR.send(hashMap, "jm_get_1", JR.get(initializerData, "STATICPAGESPASSWORD"))
            this$staticPagesSchema <- JR.send(hashMap, "jm_get_1", JR.get(initializerData, "STATICPAGESSCHEMA"))
            this$staticPagesServer <- JR.send(hashMap, "jm_get_1", JR.get(initializerData, "STATICPAGESSERVER"))
            this$staticPagesPort <- JR.send(hashMap, "jm_get_1", JR.get(initializerData, "STATICPAGESPORT"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", "Unable to get form data", this, "getFormData()", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(Initializer.jclass, "jm_getFormData_1", Initializer.jvm_getFormData_1)

Initializer.jvm_isJdbcDriverValid_1 <- function(this, jdbcDriverClassPathString) {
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
JR.defineMethod(Initializer.jclass, "jm_isJdbcDriverValid_1", Initializer.jvm_isJdbcDriverValid_1)

Initializer.jvm_isValid_0 <- function(this) {
        isValid <- TRUE
        if (!JR.send(this, "jm_isJdbcDriverValid_1", this$userJdbcDriver)) {
            isValid <- FALSE
        }
        stringValidationUtil <- StringValidationUtil.jm_getInstance_0()
        if (!JR.send(stringValidationUtil, "jm_isValidRequired_3", this$userName, Initializer.jstatic_MIN(), Initializer.jstatic_MAXDB())) {
            isValid <- FALSE
        }
        if (!JR.send(stringValidationUtil, "jm_isValidRequired_3", this$userUserName, Initializer.jstatic_MIN(), Initializer.jstatic_MAX())) {
            isValid <- FALSE
        }
        if (!JR.send(stringValidationUtil, "jm_isValidNotRequired_3", this$userPassword, Initializer.jstatic_MINPASSWORD(), Initializer.jstatic_MAX())) {
            isValid <- FALSE
        }
        if (!JR.send(this, "jm_isJdbcDriverValid_1", this$historyJdbcDriver)) {
            isValid <- FALSE
        }
        if (!JR.send(stringValidationUtil, "jm_isValidRequired_3", this$historyName, Initializer.jstatic_MIN(), Initializer.jstatic_MAXDB())) {
            isValid <- FALSE
        }
        if (!JR.send(stringValidationUtil, "jm_isValidRequired_3", this$historyUserName, Initializer.jstatic_MIN(), Initializer.jstatic_MAX())) {
            isValid <- FALSE
        }
        if (!JR.send(stringValidationUtil, "jm_isValidNotRequired_3", this$historyPassword, Initializer.jstatic_MINPASSWORD(), Initializer.jstatic_MAX())) {
            isValid <- FALSE
        }
        if (!JR.send(this, "jm_isJdbcDriverValid_1", this$logJdbcDriver)) {
            isValid <- FALSE
        }
        if (!JR.send(stringValidationUtil, "jm_isValidRequired_3", this$logName, Initializer.jstatic_MIN(), Initializer.jstatic_MAXDB())) {
            isValid <- FALSE
        }
        if (!JR.send(stringValidationUtil, "jm_isValidRequired_3", this$logUserName, Initializer.jstatic_MIN(), Initializer.jstatic_MAX())) {
            isValid <- FALSE
        }
        if (!JR.send(stringValidationUtil, "jm_isValidNotRequired_3", this$logPassword, Initializer.jstatic_MINPASSWORD(), Initializer.jstatic_MAX())) {
            isValid <- FALSE
        }
        if (!JR.send(this, "jm_isJdbcDriverValid_1", this$inventoryJdbcDriver)) {
            isValid <- FALSE
        }
        if (!JR.send(stringValidationUtil, "jm_isValidRequired_3", this$inventoryName, Initializer.jstatic_MIN(), Initializer.jstatic_MAXDB())) {
            isValid <- FALSE
        }
        if (!JR.send(stringValidationUtil, "jm_isValidRequired_3", this$inventoryUserName, Initializer.jstatic_MIN(), Initializer.jstatic_MAX())) {
            isValid <- FALSE
        }
        if (!JR.send(stringValidationUtil, "jm_isValidNotRequired_3", this$inventoryPassword, Initializer.jstatic_MINPASSWORD(), Initializer.jstatic_MAX())) {
            isValid <- FALSE
        }
        if (!JR.send(this, "jm_isJdbcDriverValid_1", this$staticPagesJdbcDriver)) {
            isValid <- FALSE
        }
        if (!JR.send(stringValidationUtil, "jm_isValidRequired_3", this$staticPagesName, Initializer.jstatic_MIN(), Initializer.jstatic_MAXDB())) {
            isValid <- FALSE
        }
        if (!JR.send(stringValidationUtil, "jm_isValidRequired_3", this$staticPagesUserName, Initializer.jstatic_MIN(), Initializer.jstatic_MAX())) {
            isValid <- FALSE
        }
        if (!JR.send(stringValidationUtil, "jm_isValidNotRequired_3", this$staticPagesPassword, Initializer.jstatic_MINPASSWORD(), Initializer.jstatic_MAX())) {
            isValid <- FALSE
        }
        return(isValid)
}
JR.defineMethod(Initializer.jclass, "jm_isValid_0", Initializer.jvm_isValid_0)

Initializer.jvm_getJdbcDriverValidationInfo_1 <- function(this, jdbcDriver) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", "The JDBC driver (")
        JR.send(stringBuffer, "jm_append_1", jdbcDriver)
        JR.send(stringBuffer, "jm_append_1", ") you have provided is not valid.<br/>")
        return(JR.toString(stringBuffer))
}
JR.defineMethod(Initializer.jclass, "jm_getJdbcDriverValidationInfo_1", Initializer.jvm_getJdbcDriverValidationInfo_1)

Initializer.jvm_getJdbcDriverSolutionInfo_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", "The following describes the possible problems and solutions regarding the Jdbc Driver error(s):<p/>")
        JR.send(stringBuffer, "jm_append_1", "1. A JDBC driver you specified is not in your classpath.<br/>")
        JR.send(stringBuffer, "jm_append_1", "Solution 1: Move the JDBC driver into any directory specified in the existing classpath. <br/>")
        JR.send(stringBuffer, "jm_append_1", "Solution 2: Add the directory that contains the JDBC driver to the classpath.<br/>")
        JR.send(stringBuffer, "jm_append_1", "Solution 3: Add the JDBC driver to the WEB-INF/lib directory where you installed this webapp.<br/>")
        JR.send(stringBuffer, "jm_append_1", "2. The JDBC driver you specified does not exit.<br/>")
        JR.send(stringBuffer, "jm_append_1", "Solution: Get a JDBC driver. <br/>")
        JR.send(stringBuffer, "jm_append_1", "3. The JDBC driver you specified is not valid.<br/>")
        JR.send(stringBuffer, "jm_append_1", "Solution: Use a valid JDBC driver.<p/>")
        return(JR.toString(stringBuffer))
}
JR.defineMethod(Initializer.jclass, "jm_getJdbcDriverSolutionInfo_0", Initializer.jvm_getJdbcDriverSolutionInfo_0)

Initializer.jvm_getInvalidInfo_0 <- function(this) {
        isJdbcDriversValid <- TRUE
        stringBuffer <- StringMaker.jnew_0()
        if (!JR.send(this, "jm_isJdbcDriverValid_1", this$userJdbcDriver)) {
            isJdbcDriversValid <- FALSE
            JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getJdbcDriverValidationInfo_1", this$userJdbcDriver))
        }
        stringValidationUtil <- StringValidationUtil.jm_getInstance_0()
        if (!JR.send(stringValidationUtil, "jm_isValidRequired_3", this$userName, Initializer.jstatic_MIN(), Initializer.jstatic_MAXDB())) {
            JR.send(stringBuffer, "jm_append_1", JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat("User db name should be < ", JR.str(Initializer.jstatic_MAXDB()))), " and > ")), JR.str(Initializer.jstatic_MIN()))), " characters in length.<br />"))
        }
        if (!JR.send(stringValidationUtil, "jm_isValidRequired_3", this$userUserName, Initializer.jstatic_MIN(), Initializer.jstatic_MAX())) {
            JR.send(stringBuffer, "jm_append_1", JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat("User db username should be < ", JR.str(Initializer.jstatic_MAX()))), " and > ")), JR.str(Initializer.jstatic_MIN()))), " characters in length.<br />"))
        }
        if (!JR.send(stringValidationUtil, "jm_isValidNotRequired_3", this$userPassword, Initializer.jstatic_MINPASSWORD(), Initializer.jstatic_MAX())) {
            JR.send(stringBuffer, "jm_append_1", JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat("User DB password should be < ", JR.str(Initializer.jstatic_MAX()))), " and > ")), JR.str(Initializer.jstatic_MINPASSWORD()))), " characters in length.<br />"))
        }
        if (!JR.send(this, "jm_isJdbcDriverValid_1", this$historyJdbcDriver)) {
            isJdbcDriversValid <- FALSE
            JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getJdbcDriverValidationInfo_1", this$historyJdbcDriver))
        }
        if (!JR.send(stringValidationUtil, "jm_isValidRequired_3", this$historyName, Initializer.jstatic_MIN(), Initializer.jstatic_MAXDB())) {
            JR.send(stringBuffer, "jm_append_1", JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat("History db should be < ", JR.str(Initializer.jstatic_MAXDB()))), " and > ")), JR.str(Initializer.jstatic_MIN()))), " characters in length.<br />"))
        }
        if (!JR.send(stringValidationUtil, "jm_isValidRequired_3", this$historyUserName, Initializer.jstatic_MIN(), Initializer.jstatic_MAX())) {
            JR.send(stringBuffer, "jm_append_1", JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat("History db username should be < ", JR.str(Initializer.jstatic_MAX()))), " and > ")), JR.str(Initializer.jstatic_MIN()))), " characters in length.<br />"))
        }
        if (!JR.send(stringValidationUtil, "jm_isValidNotRequired_3", this$historyPassword, Initializer.jstatic_MINPASSWORD(), Initializer.jstatic_MAX())) {
            JR.send(stringBuffer, "jm_append_1", JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat("History db password should be < ", JR.str(Initializer.jstatic_MAX()))), " and > ")), JR.str(Initializer.jstatic_MINPASSWORD()))), " characters in length.<br />"))
        }
        if (!JR.send(this, "jm_isJdbcDriverValid_1", this$logJdbcDriver)) {
            isJdbcDriversValid <- FALSE
            JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getJdbcDriverValidationInfo_1", this$logJdbcDriver))
        }
        if (!JR.send(stringValidationUtil, "jm_isValidRequired_3", this$logName, Initializer.jstatic_MIN(), Initializer.jstatic_MAXDB())) {
            JR.send(stringBuffer, "jm_append_1", JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat("Log db should be < ", JR.str(Initializer.jstatic_MAXDB()))), " and > ")), JR.str(Initializer.jstatic_MIN()))), " characters in length.<br />"))
        }
        if (!JR.send(stringValidationUtil, "jm_isValidRequired_3", this$logUserName, Initializer.jstatic_MIN(), Initializer.jstatic_MAX())) {
            JR.send(stringBuffer, "jm_append_1", JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat("Log db username should be < ", JR.str(Initializer.jstatic_MAX()))), " and > ")), JR.str(Initializer.jstatic_MIN()))), " characters in length.<br />"))
        }
        if (!JR.send(stringValidationUtil, "jm_isValidNotRequired_3", this$logPassword, Initializer.jstatic_MINPASSWORD(), Initializer.jstatic_MAX())) {
            JR.send(stringBuffer, "jm_append_1", JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat("Log db password should be < ", JR.str(Initializer.jstatic_MAX()))), " and > ")), JR.str(Initializer.jstatic_MINPASSWORD()))), " characters in length.<br />"))
        }
        if (!JR.send(this, "jm_isJdbcDriverValid_1", this$inventoryJdbcDriver)) {
            isJdbcDriversValid <- FALSE
            JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getJdbcDriverValidationInfo_1", this$inventoryJdbcDriver))
        }
        if (!JR.send(stringValidationUtil, "jm_isValidRequired_3", this$inventoryName, Initializer.jstatic_MIN(), Initializer.jstatic_MAXDB())) {
            JR.send(stringBuffer, "jm_append_1", JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat("Inventory db should be < ", JR.str(Initializer.jstatic_MAXDB()))), " and > ")), JR.str(Initializer.jstatic_MIN()))), " characters in length.<br />"))
        }
        if (!JR.send(stringValidationUtil, "jm_isValidRequired_3", this$inventoryUserName, Initializer.jstatic_MIN(), Initializer.jstatic_MAX())) {
            JR.send(stringBuffer, "jm_append_1", JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat("Inventory db username should be < ", JR.str(Initializer.jstatic_MAX()))), " and > ")), JR.str(Initializer.jstatic_MIN()))), " characters in length.<br />"))
        }
        if (!JR.send(stringValidationUtil, "jm_isValidNotRequired_3", this$inventoryPassword, Initializer.jstatic_MINPASSWORD(), Initializer.jstatic_MAX())) {
            JR.send(stringBuffer, "jm_append_1", JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat("Inventory DB password should be < ", JR.str(Initializer.jstatic_MAX()))), " and > ")), JR.str(Initializer.jstatic_MINPASSWORD()))), " characters in length.<br />"))
        }
        if (!JR.send(this, "jm_isJdbcDriverValid_1", this$staticPagesJdbcDriver)) {
            isJdbcDriversValid <- FALSE
            JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getJdbcDriverValidationInfo_1", this$staticPagesJdbcDriver))
        }
        if (!JR.send(stringValidationUtil, "jm_isValidRequired_3", this$staticPagesName, Initializer.jstatic_MIN(), Initializer.jstatic_MAXDB())) {
            JR.send(stringBuffer, "jm_append_1", JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat("Static Pages db should be < ", JR.str(Initializer.jstatic_MAXDB()))), " and > ")), JR.str(Initializer.jstatic_MIN()))), " characters in length.<br />"))
        }
        if (!JR.send(stringValidationUtil, "jm_isValidRequired_3", this$staticPagesUserName, Initializer.jstatic_MIN(), Initializer.jstatic_MAX())) {
            JR.send(stringBuffer, "jm_append_1", JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat("Static Pages db username should be < ", JR.str(Initializer.jstatic_MAX()))), " and > ")), JR.str(Initializer.jstatic_MIN()))), " characters in length.<br />"))
        }
        if (!JR.send(stringValidationUtil, "jm_isValidNotRequired_3", this$staticPagesPassword, Initializer.jstatic_MINPASSWORD(), Initializer.jstatic_MAX())) {
            JR.send(stringBuffer, "jm_append_1", JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat("Static Pages DB password should be < ", JR.str(Initializer.jstatic_MAX()))), " and > ")), JR.str(Initializer.jstatic_MINPASSWORD()))), " characters in length.<br />"))
        }
        if (!isJdbcDriversValid) {
            JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getJdbcDriverSolutionInfo_0"))
        }
        return(JR.toString(stringBuffer))
}
JR.defineMethod(Initializer.jclass, "jm_getInvalidInfo_0", Initializer.jvm_getInvalidInfo_0)

Initializer.jvm_set_0 <- function(this) {
        JR.send(this$logUtil, "jm_putF_3", "Creating DB connection files", this, "set()")
        userDbInitInfo <- UserDbInitInfo.jnew_1(FALSE)
        JR.send(userDbInitInfo, "jm_setJdbcDriver_1", this$userJdbcDriver)
        JR.send(userDbInitInfo, "jm_setName_1", this$userName)
        JR.send(userDbInitInfo, "jm_setUserName_1", this$userUserName)
        JR.send(userDbInitInfo, "jm_setPassword_1", this$userPassword)
        JR.send(userDbInitInfo, "jm_setSchema_1", this$userSchema)
        JR.send(userDbInitInfo, "jm_setServer_1", this$userServer)
        JR.send(userDbInitInfo, "jm_setPort_1", this$userPort)
        JR.send(userDbInitInfo, "jm_setHasRead_1", TRUE)
        JR.send(userDbInitInfo, "jm_write_0")
        historyDbInitInfo <- HistoryDbInitInfo.jnew_1(FALSE)
        JR.send(historyDbInitInfo, "jm_setJdbcDriver_1", this$historyJdbcDriver)
        JR.send(historyDbInitInfo, "jm_setName_1", this$historyName)
        JR.send(historyDbInitInfo, "jm_setUserName_1", this$historyUserName)
        JR.send(historyDbInitInfo, "jm_setPassword_1", this$historyPassword)
        JR.send(historyDbInitInfo, "jm_setSchema_1", this$historySchema)
        JR.send(historyDbInitInfo, "jm_setServer_1", this$historyServer)
        JR.send(historyDbInitInfo, "jm_setPort_1", this$historyPort)
        JR.send(historyDbInitInfo, "jm_setHasRead_1", TRUE)
        JR.send(historyDbInitInfo, "jm_write_0")
        logDbInitInfo <- LogDbInitInfo.jnew_1(FALSE)
        JR.send(logDbInitInfo, "jm_setJdbcDriver_1", this$logJdbcDriver)
        JR.send(logDbInitInfo, "jm_setName_1", this$logName)
        JR.send(logDbInitInfo, "jm_setUserName_1", this$logUserName)
        JR.send(logDbInitInfo, "jm_setPassword_1", this$logPassword)
        JR.send(logDbInitInfo, "jm_setSchema_1", this$logSchema)
        JR.send(logDbInitInfo, "jm_setServer_1", this$logServer)
        JR.send(logDbInitInfo, "jm_setPort_1", this$logPort)
        JR.send(logDbInitInfo, "jm_setHasRead_1", TRUE)
        JR.send(logDbInitInfo, "jm_write_0")
        staticPagesDbInitInfo <- StaticPagesDbInitInfo.jnew_1(FALSE)
        JR.send(staticPagesDbInitInfo, "jm_setJdbcDriver_1", this$staticPagesJdbcDriver)
        JR.send(staticPagesDbInitInfo, "jm_setName_1", this$staticPagesName)
        JR.send(staticPagesDbInitInfo, "jm_setUserName_1", this$staticPagesUserName)
        JR.send(staticPagesDbInitInfo, "jm_setPassword_1", this$staticPagesPassword)
        JR.send(staticPagesDbInitInfo, "jm_setSchema_1", this$staticPagesSchema)
        JR.send(staticPagesDbInitInfo, "jm_setServer_1", this$staticPagesServer)
        JR.send(staticPagesDbInitInfo, "jm_setPort_1", this$staticPagesPort)
        JR.send(staticPagesDbInitInfo, "jm_setHasRead_1", TRUE)
        JR.send(staticPagesDbInitInfo, "jm_write_0")
        inventoryDbInitInfo <- InventoryDbInitInfo.jnew_1(FALSE)
        JR.send(inventoryDbInitInfo, "jm_setJdbcDriver_1", this$inventoryJdbcDriver)
        JR.send(inventoryDbInitInfo, "jm_setName_1", this$inventoryName)
        JR.send(inventoryDbInitInfo, "jm_setUserName_1", this$inventoryUserName)
        JR.send(inventoryDbInitInfo, "jm_setPassword_1", this$inventoryPassword)
        JR.send(inventoryDbInitInfo, "jm_setSchema_1", this$inventorySchema)
        JR.send(inventoryDbInitInfo, "jm_setServer_1", this$inventoryServer)
        JR.send(inventoryDbInitInfo, "jm_setPort_1", this$inventoryPort)
        JR.send(inventoryDbInitInfo, "jm_setHasRead_1", TRUE)
        JR.send(inventoryDbInitInfo, "jm_write_0")
        JR.send(this$logUtil, "jm_putF_3", "Created DB connection files", this, "set()")
}
JR.defineMethod(Initializer.jclass, "jm_set_0", Initializer.jvm_set_0)



