# 
# To change this license header, choose License Headers in Project Properties. 
# To change this template file, choose Tools | Templates 
# and open the template in the editor.  
# Generated Code Do Not Modify
# package org.allbinary.logic.communication.sql

AbDatabaseManagement.jclass <- JR.newClass("AbDatabaseManagement", function() AbSqlBean.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, sqlCommandLog = NULL, GRANT_ALL = NULL, DOT_STAR = NULL, TO = NULL, AT_LOCALHOST = NULL, IDENTIFIED_BY = NULL, WITH_GRANT_OPTION = NULL, FAILED = NULL, GET_HOST_NAME = NULL, METHOD_ADD_USER = NULL, METHOD_ADD_USERS = NULL, METHOD_ADD_DB = NULL, METHOD_ADD_DATABASES = NULL, METHOD_ADD_TABLES = NULL, UNABLE_TO_CREATE_USER = NULL, UNABLE_TO_CREATE_DATABASE = NULL, UNABLE_TO_CREATE_TABLES = NULL, ADD_TABLES_RESULTS_LABEL = NULL), FALSE)
AbDatabaseManagement.jclinitDone <- FALSE
AbDatabaseManagement.jclinit <- function() {
    if (!AbDatabaseManagement.jclinitDone) {
        AbDatabaseManagement.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AbDatabaseManagement.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$sqlCommandLog <- StringMaker.jnew_0()
    this$GRANT_ALL <- "GRANT SELECT, INSERT, UPDATE, DELETE, CREATE, DROP, INDEX, ALTER ON "
    this$DOT_STAR <- ".*"
    this$TO <- " TO "
    this$AT_LOCALHOST <- "@localhost"
    this$IDENTIFIED_BY <- " IDENTIFIED BY '"
    this$WITH_GRANT_OPTION <- "' WITH GRANT OPTION"
    this$FAILED <- "Failed"
    this$GET_HOST_NAME <- "getHostName()"
    this$METHOD_ADD_USER <- "addUser()"
    this$METHOD_ADD_USERS <- "addUsers()"
    this$METHOD_ADD_DB <- "addDb()"
    this$METHOD_ADD_DATABASES <- "addDatabases()"
    this$METHOD_ADD_TABLES <- "addTables()"
    this$UNABLE_TO_CREATE_USER <- "Unable to Create User: "
    this$UNABLE_TO_CREATE_DATABASE <- "Unable to Create Database: "
    this$UNABLE_TO_CREATE_TABLES <- "Unable to Create Tables"
    this$ADD_TABLES_RESULTS_LABEL <- "Add Table Results: "
    invisible(NULL)
}

AbDatabaseManagement.jinit_1 <- function(this, jp1) {
    invisible(this)
}
AbDatabaseManagement.jnew_1 <- function(jp1) { this <- JR.newObject(AbDatabaseManagement.jclass); AbDatabaseManagement.jinit_1(this, jp1); this }

AbDatabaseManagement.jvm_getHostName_0 <- function(this) {
        jcaught1 <- tryCatch({
            addr <- InetAddress.jm_getLocalHost_0()
            return(JR.send(addr, "jm_getHostName_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", this$FAILED, this, this$GET_HOST_NAME, e)
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AbDatabaseManagement.jclass, "jm_getHostName_0", AbDatabaseManagement.jvm_getHostName_0)

AbDatabaseManagement.jvm_addDbUser_4 <- function(this, hostName, db, userName, password) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", this$GRANT_ALL)
        JR.send(stringBuffer, "jm_append_1", db)
        JR.send(stringBuffer, "jm_append_1", this$DOT_STAR)
        JR.send(stringBuffer, "jm_append_1", this$TO)
        JR.send(stringBuffer, "jm_append_1", userName)
        JR.send(stringBuffer, "jm_append_1", hostName)
        JR.send(stringBuffer, "jm_append_1", this$IDENTIFIED_BY)
        JR.send(stringBuffer, "jm_append_1", password)
        JR.send(stringBuffer, "jm_append_1", this$WITH_GRANT_OPTION)
        sqlStatement <- JR.toString(stringBuffer)
        JR.send(this$sqlCommandLog, "jm_append_1", sqlStatement)
        JR.send(this$sqlCommandLog, "jm_append_1", JR.get(this$commonSeps, "NEW_LINE"))
        JR.sendSuper(AbDatabaseManagement.jclass, this, "jm_executeSQLStatement_1", sqlStatement)
        return(TRUE)
}
JR.defineMethod(AbDatabaseManagement.jclass, "jm_addDbUser_4", AbDatabaseManagement.jvm_addDbUser_4)

AbDatabaseManagement.jvm_addDbUser_3 <- function(this, db, userName, password) {
        jcaught1 <- tryCatch({
            JR.send(this, "jm_addDbUser_4", this$AT_LOCALHOST, db, userName, password)
            hostName <- JR.send(this, "jm_getHostName_0")
            if (!is.null(hostName)) {
                JR.send(this, "jm_addDbUser_4", hostName, db, userName, password)
            }
            return(TRUE)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.concat(JR.str(this$UNABLE_TO_CREATE_USER), JR.str(userName)), this, this$METHOD_ADD_USER, e)
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AbDatabaseManagement.jclass, "jm_addDbUser_3", AbDatabaseManagement.jvm_addDbUser_3)

AbDatabaseManagement.jvm_addDb_1 <- function(this, db) {
        jcaught1 <- tryCatch({
            sqlStatement <- JR.concat(JR.str(JR.get(this$sqlStrings, "CREATE_DATABASE")), JR.str(db))
            JR.send(this$sqlCommandLog, "jm_append_1", sqlStatement)
            JR.send(this$sqlCommandLog, "jm_append_1", JR.get(this$commonSeps, "NEW_LINE"))
            JR.sendSuper(AbDatabaseManagement.jclass, this, "jm_executeSQLStatement_1", sqlStatement)
            return(TRUE)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.concat(JR.str(this$UNABLE_TO_CREATE_DATABASE), JR.str(db)), this, this$METHOD_ADD_DB, e)
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AbDatabaseManagement.jclass, "jm_addDb_1", AbDatabaseManagement.jvm_addDb_1)



