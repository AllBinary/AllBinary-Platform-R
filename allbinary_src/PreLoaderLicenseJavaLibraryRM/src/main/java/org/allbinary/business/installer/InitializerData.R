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

InitializerData.jclass <- JR.newClass("InitializerData", function() JObject.jclass, function() list(),
    list(DBUSER = NULL, DBPASSWORD = NULL, ADMINJDBCDRIVER = NULL, ADMINSCHEMA = NULL, ADMINSERVER = NULL, ADMINPORT = NULL, CUSTOMERJDBCDRIVER = NULL, CUSTOMERNAME = NULL, CUSTOMERUSERNAME = NULL, CUSTOMERPASSWORD = NULL, CUSTOMERSCHEMA = NULL, CUSTOMERSERVER = NULL, CUSTOMERPORT = NULL, HISTORYJDBCDRIVER = NULL, HISTORYNAME = NULL, HISTORYUSERNAME = NULL, HISTORYPASSWORD = NULL, HISTORYSCHEMA = NULL, HISTORYSERVER = NULL, HISTORYPORT = NULL, LOGJDBCDRIVER = NULL, LOGNAME = NULL, LOGUSERNAME = NULL, LOGPASSWORD = NULL, LOGSCHEMA = NULL, LOGSERVER = NULL, LOGPORT = NULL, INVENTORYJDBCDRIVER = NULL, INVENTORYNAME = NULL, INVENTORYUSERNAME = NULL, INVENTORYPASSWORD = NULL, INVENTORYSCHEMA = NULL, INVENTORYSERVER = NULL, INVENTORYPORT = NULL, STATICPAGESJDBCDRIVER = NULL, STATICPAGESNAME = NULL, STATICPAGESUSERNAME = NULL, STATICPAGESPASSWORD = NULL, STATICPAGESSCHEMA = NULL, STATICPAGESSERVER = NULL, STATICPAGESPORT = NULL), FALSE)
InitializerData.jcell_instance <- NULL
InitializerData.jclinitDone <- FALSE
InitializerData.jclinit <- function() {
    if (!InitializerData.jclinitDone) {
        InitializerData.jclinitDone <<- TRUE
        InitializerData.jcell_instance <<- InitializerData.jnew_0()
    }
    invisible(NULL)
}
InitializerData.jstatic_instance <- function() { InitializerData.jclinit(); InitializerData.jcell_instance }
InitializerData.jsetstatic_instance <- function(jvalue) { InitializerData.jclinit(); InitializerData.jcell_instance <<- jvalue; invisible(jvalue) }

InitializerData.jfields <- function(this) {
    this$DBUSER <- "DBUSER"
    this$DBPASSWORD <- "DBPASSWORD"
    this$ADMINJDBCDRIVER <- "ADMIN_JDBCDRIVER"
    this$ADMINSCHEMA <- "ADMINSCHEMA"
    this$ADMINSERVER <- "ADMINSERVER"
    this$ADMINPORT <- "ADMINPORT"
    this$CUSTOMERJDBCDRIVER <- "CUSTOMER_JDBCDRIVER"
    this$CUSTOMERNAME <- "CUSTOMERNAME"
    this$CUSTOMERUSERNAME <- "CUSTOMERUSERNAME"
    this$CUSTOMERPASSWORD <- "CUSTOMERPASSWORD"
    this$CUSTOMERSCHEMA <- "CUSTOMERSCHEMA"
    this$CUSTOMERSERVER <- "CUSTOMERSERVER"
    this$CUSTOMERPORT <- "CUSTOMERPORT"
    this$HISTORYJDBCDRIVER <- "HISTORY_JDBCDRIVER"
    this$HISTORYNAME <- "HISTORYNAME"
    this$HISTORYUSERNAME <- "HISTORYUSERNAME"
    this$HISTORYPASSWORD <- "HISTORYPASSWORD"
    this$HISTORYSCHEMA <- "HISTORYSCHEMA"
    this$HISTORYSERVER <- "HISTORYSERVER"
    this$HISTORYPORT <- "HISTORYPORT"
    this$LOGJDBCDRIVER <- "LOG_JDBCDRIVER"
    this$LOGNAME <- "LOGNAME"
    this$LOGUSERNAME <- "LOGUSERNAME"
    this$LOGPASSWORD <- "LOGPASSWORD"
    this$LOGSCHEMA <- "LOGSCHEMA"
    this$LOGSERVER <- "LOGSERVER"
    this$LOGPORT <- "LOGPORT"
    this$INVENTORYJDBCDRIVER <- "INVENTORY_JDBCDRIVER"
    this$INVENTORYNAME <- "INVENTORYNAME"
    this$INVENTORYUSERNAME <- "INVENTORYUSERNAME"
    this$INVENTORYPASSWORD <- "INVENTORYPASSWORD"
    this$INVENTORYSCHEMA <- "INVENTORYSCHEMA"
    this$INVENTORYSERVER <- "INVENTORYSERVER"
    this$INVENTORYPORT <- "INVENTORYPORT"
    this$STATICPAGESJDBCDRIVER <- "STATICPAGES_JDBCDRIVER"
    this$STATICPAGESNAME <- "STATICPAGESNAME"
    this$STATICPAGESUSERNAME <- "STATICPAGESUSERNAME"
    this$STATICPAGESPASSWORD <- "STATICPAGESPASSWORD"
    this$STATICPAGESSCHEMA <- "STATICPAGESSCHEMA"
    this$STATICPAGESSERVER <- "STATICPAGESSERVER"
    this$STATICPAGESPORT <- "STATICPAGESPORT"
    invisible(NULL)
}
InitializerData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    InitializerData.jfields(this)
    invisible(this)
}
InitializerData.jnew_0 <- function() { this <- JR.newObject(InitializerData.jclass); InitializerData.jinit_0(this); this }

InitializerData.jm_getInstance_0 <- function() {
        return(InitializerData.jstatic_instance())
}

InitializerData.jvm_getJdbcDriverSolutionInfo_0 <- function(this) {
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
JR.defineMethod(InitializerData.jclass, "jm_getJdbcDriverSolutionInfo_0", InitializerData.jvm_getJdbcDriverSolutionInfo_0)



