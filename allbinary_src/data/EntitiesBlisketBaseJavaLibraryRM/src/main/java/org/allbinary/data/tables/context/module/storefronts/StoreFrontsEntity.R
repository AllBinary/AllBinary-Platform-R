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
# package org.allbinary.data.tables.context.module.storefronts

StoreFrontsEntity.jclass <- JR.newClass("StoreFrontsEntity", function() AbSqlBean.jclass, function() list(StoreFrontsEntityInterface.jclass),
    list(logUtil = NULL, tableName = NULL), FALSE)
StoreFrontsEntity.jclinitDone <- FALSE
StoreFrontsEntity.jclinit <- function() {
    if (!StoreFrontsEntity.jclinitDone) {
        StoreFrontsEntity.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

StoreFrontsEntity.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$tableName <- "storefronts"
    invisible(NULL)
}

StoreFrontsEntity.jinit_0 <- function(this) {
        AbSqlBean.jinit_1(this, UserDbInitInfo.jnew_0())
        StoreFrontsEntity.jfields(this)
        JR.send(this, "jm_setTableName_1", this$tableName)
    invisible(this)
}
StoreFrontsEntity.jnew_0 <- function() { this <- JR.newObject(StoreFrontsEntity.jclass); StoreFrontsEntity.jinit_0(this); this }

StoreFrontsEntity.jvm_insert_1 <- function(this, values) {
        jcaught1 <- tryCatch({
            JR.sendSuper(StoreFrontsEntity.jclass, this, "jm_insert_1", values)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "SUCCESS"), this, this$INSERT)
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "FAILURE"), this, this$INSERT, e)
            }
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(StoreFrontsEntity.jclass, "jm_insert_1", StoreFrontsEntity.jvm_insert_1)

StoreFrontsEntity.jvm_delete_1 <- function(this, value) {
        jcaught1 <- tryCatch({
            JR.sendSuper(StoreFrontsEntity.jclass, this, "jm_deleteWhere_2", JR.get(StoreFrontData.jm_getInstance_0(), "NAME"), value)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "SUCCESS"), this, JR.get(this$commonStrings, "delete"))
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "FAILURE"), this, JR.get(this$commonStrings, "delete"), e)
            }
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(StoreFrontsEntity.jclass, "jm_delete_1", StoreFrontsEntity.jvm_delete_1)

StoreFrontsEntity.jvm_getStoreFrontInterface_1 <- function(this, name) {
        keysAndValues <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(keysAndValues, "jm_put_2", JR.get(StoreFrontData.jm_getInstance_0(), "NAME"), name)
        storeHashMap <- JR.sendSuper(StoreFrontsEntity.jclass, this, "jm_getRow_1", keysAndValues)
        if (!is.null(storeHashMap)) {
            return(StoreFront.jnew_1(storeHashMap))
        } else {
            return(StoreFront.jnew_0())
        }
}
JR.defineMethod(StoreFrontsEntity.jclass, "jm_getStoreFrontInterface_1", StoreFrontsEntity.jvm_getStoreFrontInterface_1)

StoreFrontsEntity.jvm_getStoreFrontNames_0 <- function(this) {
        storeFrontNames <- JR.sendSuper(StoreFrontsEntity.jclass, this, "jm_getColumn_1", JR.get(StoreFrontData.jm_getInstance_0(), "NAME"))
        return(storeFrontNames)
}
JR.defineMethod(StoreFrontsEntity.jclass, "jm_getStoreFrontNames_0", StoreFrontsEntity.jvm_getStoreFrontNames_0)

StoreFrontsEntity.jvm_update_1 <- function(this, updatedValues) {
        JR.sendSuper(StoreFrontsEntity.jclass, this, "jm_updateWhere_3", JR.get(StoreFrontData.jm_getInstance_0(), "NAME"), JR.send(updatedValues, "jm_get_1", JR.get(StoreFrontData.jm_getInstance_0(), "NAME")), updatedValues)
}
JR.defineMethod(StoreFrontsEntity.jclass, "jm_update_1", StoreFrontsEntity.jvm_update_1)

StoreFrontsEntity.jvm_createTableStatement_0 <- function(this) {
        storeFrontData <- StoreFrontData.jm_getInstance_0()
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "CREATE_TABLE"))
        JR.send(stringBuffer, "jm_append_1", this$tableName)
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "START"))
        JR.send(stringBuffer, "jm_append_1", JR.get(storeFrontData, "NAME"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "SIXTY_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(storeFrontData, "HOMEHOSTNAME"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(storeFrontData, "HOMEHOSTNAMEPATH"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(storeFrontData, "HOSTNAME"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(storeFrontData, "HOSTNAMEPATH"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(storeFrontData, "TESTHOMEHOSTNAME"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(storeFrontData, "TESTHOMEHOSTNAMEPATH"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(storeFrontData, "TESTHOSTNAME"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(storeFrontData, "TESTHOSTNAMEPATH"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(storeFrontData, "IMAGEPATH"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(storeFrontData, "STATICPATH"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(storeFrontData, "CATEGORYPATH"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(storeFrontData, "INVENTORYCONTROL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(storeFrontData, "CONFIGURATION"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "BLOB_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(storeFrontData, "SUBSTORES"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(storeFrontData, "TAGLOCATION"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(storeFrontData, "PACKAGELOCATION"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(storeFrontData, "FTP"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(storeFrontData, "FTPPATH"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(storeFrontData, "FTPUSERNAME"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(storeFrontData, "FTPPASSWORD"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(storeFrontData, "TESTFTP"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(storeFrontData, "TESTFTPPATH"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(storeFrontData, "TESTFTPUSERNAME"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(storeFrontData, "TESTFTPPASSWORD"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(EntryData.jm_getInstance_0(), "TIMECREATED"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(JR.send(EntryData.jm_getInstance_0(), "jm_getInstance_0"), "LASTMODIFIED"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "PRIMARY_KEY"))
        JR.send(stringBuffer, "jm_append_1", JR.get(storeFrontData, "NAME"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "END"))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(StoreFrontsEntity.jclass, "jm_createTableStatement_0", StoreFrontsEntity.jvm_createTableStatement_0)

StoreFrontsEntity.jvm_createTable_0 <- function(this) {
        return(JR.sendSuper(StoreFrontsEntity.jclass, this, "jm_createTable_1", JR.send(this, "jm_createTableStatement_0")))
}
JR.defineMethod(StoreFrontsEntity.jclass, "jm_createTable_0", StoreFrontsEntity.jvm_createTable_0)

StoreFrontsEntity.jvm_dropTable_0 <- function(this) {
        return(JR.sendSuper(StoreFrontsEntity.jclass, this, "jm_dropTable_0"))
}
JR.defineMethod(StoreFrontsEntity.jclass, "jm_dropTable_0", StoreFrontsEntity.jvm_dropTable_0)



