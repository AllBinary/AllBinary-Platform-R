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
# package org.allbinary.business.init

InitInfoEntity.jclass <- JR.newClass("InitInfoEntity", function() InitSql.jclass, function() list(),
    list(NAME = NULL, NOTHING = NULL, tableName = NULL, tableData = NULL, NOT_IN_DB = NULL, METHOD_GET = NULL, METHOD_IS = NULL, METHOD_ADD = NULL, CREATED_SUCCESS = NULL, FAILED_TO_CREATE = NULL), FALSE)
InitInfoEntity.jclinitDone <- FALSE
InitInfoEntity.jclinit <- function() {
    if (!InitInfoEntity.jclinitDone) {
        InitInfoEntity.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

InitInfoEntity.jfields <- function(this) {
    this$NAME <- "InitInfoEntity"
    this$NOTHING <- "NOTHING"
    this$tableName <- "initdata"
    invisible(NULL)
    this$NOT_IN_DB <- "Not In DB"
    this$METHOD_GET <- "get()"
    this$METHOD_IS <- "is()"
    this$METHOD_ADD <- "add()"
    this$CREATED_SUCCESS <- " Created Successfully"
    this$FAILED_TO_CREATE <- "Failed to create "
    invisible(NULL)
}

InitInfoEntity.jinit_0 <- function(this) {
        InitSql.jinit_1(this, UserDbInitInfo.jnew_0())
        InitInfoEntity.jfields(this)
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "CREATE_TABLE"))
        JR.send(stringBuffer, "jm_append_1", this$tableName)
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "START"))
        JR.send(stringBuffer, "jm_append_1", this$NOTHING)
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(InitInfo.jm_getInstance_0(), "TESTING"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(InitInfo.jm_getInstance_0(), "TESTHTMLPATH"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(InitInfo.jm_getInstance_0(), "MAINPATH"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "PRIMARY_KEY"))
        JR.send(stringBuffer, "jm_append_1", this$NOTHING)
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "END"))
        this$tableData <- JR.toString(stringBuffer)
        JR.send(this, "jm_setTable_1", this$tableName)
    invisible(this)
}
InitInfoEntity.jnew_0 <- function() { this <- JR.newObject(InitInfoEntity.jclass); InitInfoEntity.jinit_0(this); this }

InitInfoEntity.jvm_get_0 <- function(this) {
        jcaught1 <- tryCatch({
            keyAndValue <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
            JR.send(keyAndValue, "jm_put_2", this$NOTHING, this$NOTHING)
            hashMap <- JR.send(this, "jm_getRow_1", keyAndValue)
            if (!is.null(hashMap)) {
                JR.send(InitInfo.jm_getInstance_0(), "jm_set_1", hashMap)
                return(TRUE)
            } else {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "PRELOADER"))) {
                    PreLogUtil.jm_put_3(this$NOT_IN_DB, this$NAME, this$METHOD_GET)
                }
                return(FALSE)
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "PRELOADERERROR"))) {
                PreLogUtil.jm_putOE_4(JR.get(this$commonStrings, "EXCEPTION"), this$NAME, this$METHOD_GET, e)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(InitInfoEntity.jclass, "jm_get_0", InitInfoEntity.jvm_get_0)

InitInfoEntity.jvm_is_0 <- function(this) {
        jcaught1 <- tryCatch({
            keyAndValue <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
            JR.send(keyAndValue, "jm_put_2", this$NOTHING, this$NOTHING)
            hashMap <- JR.send(this, "jm_getRow_1", keyAndValue)
            if (!is.null(hashMap)) {
                return(TRUE)
            } else {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "PRELOADER"))) {
                    PreLogUtil.jm_put_3(this$NOT_IN_DB, this$NAME, this$METHOD_IS)
                }
                return(FALSE)
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "PRELOADERERROR"))) {
                PreLogUtil.jm_putOE_4(JR.get(this$commonStrings, "EXCEPTION"), this$NAME, this$METHOD_IS, e)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(InitInfoEntity.jclass, "jm_is_0", InitInfoEntity.jvm_is_0)

InitInfoEntity.jvm_update_0 <- function(this) {
        JR.send(this, "jm_updateWhere_3", this$NOTHING, this$NOTHING, JR.send(InitInfo.jm_getInstance_0(), "jm_toHashMap_0"))
}
JR.defineMethod(InitInfoEntity.jclass, "jm_update_0", InitInfoEntity.jvm_update_0)

InitInfoEntity.jvm_add_0 <- function(this) {
        jcaught1 <- tryCatch({
            values <- BasicArrayListD.jnew_0()
            JR.send(values, "jm_add_1", this$NOTHING)
            JR.send(values, "jm_add_1", JR.send(InitInfo.jm_getInstance_0(), "jm_getTesting_0"))
            JR.send(values, "jm_add_1", JR.send(InitInfo.jm_getInstance_0(), "jm_getTestHtmlPath_0"))
            JR.send(values, "jm_add_1", JR.send(InitInfo.jm_getInstance_0(), "jm_getMainPath_0"))
            JR.send(this, "jm_insert_1", values)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "PRELOADERERROR"))) {
                PreLogUtil.jm_putOE_4(JR.get(this$commonStrings, "EXCEPTION"), this$NAME, this$METHOD_ADD, e)
            }
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(InitInfoEntity.jclass, "jm_add_0", InitInfoEntity.jvm_add_0)

InitInfoEntity.jvm_createTable_0 <- function(this) {
        if (JR.sendSuper(InitInfoEntity.jclass, this, "jm_createTable_1", this$tableData)) {
            return(JR.concat(JR.str(this$tableName), JR.str(this$CREATED_SUCCESS)))
        } else {
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", this$FAILED_TO_CREATE)
            JR.send(stringBuffer, "jm_append_1", this$tableData)
            JR.send(stringBuffer, "jm_append_1", JR.get(AbPathData.jm_getInstance_0(), "EXTENSION_SEP"))
            return(JR.toString(stringBuffer))
        }
}
JR.defineMethod(InitInfoEntity.jclass, "jm_createTable_0", InitInfoEntity.jvm_createTable_0)



