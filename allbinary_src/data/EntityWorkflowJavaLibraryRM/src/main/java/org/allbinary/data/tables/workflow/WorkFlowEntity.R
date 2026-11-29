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
# package org.allbinary.data.tables.workflow

WorkFlowEntity.jclass <- JR.newClass("WorkFlowEntity", function() AbSqlBean.jclass, function() list(WorkFlowEntityInterface.jclass),
    list(logUtil = NULL, abeClientInformation = NULL, tableName = NULL, METHOD_GET = NULL, METHOD_UPDATE = NULL), FALSE)
WorkFlowEntity.jclinitDone <- FALSE
WorkFlowEntity.jclinit <- function() {
    if (!WorkFlowEntity.jclinitDone) {
        WorkFlowEntity.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

WorkFlowEntity.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$abeClientInformation <- ServiceClientInformationInterfaceFactory.jm_getInstance_0()
    this$tableName <- "workflows"
    this$METHOD_GET <- "get()"
    this$METHOD_UPDATE <- "update"
    invisible(NULL)
}

WorkFlowEntity.jinit_0 <- function(this) {
        AbSqlBean.jinit_1(this, UserDbInitInfo.jnew_0())
        WorkFlowEntity.jfields(this)
        JR.send(this, "jm_setTableName_1", this$tableName)
    invisible(this)
}
WorkFlowEntity.jnew_0 <- function() { this <- JR.newObject(WorkFlowEntity.jclass); WorkFlowEntity.jinit_0(this); this }

WorkFlowEntity.jvm_insert_1 <- function(this, values) {
        jcaught1 <- tryCatch({
            JR.sendSuper(WorkFlowEntity.jclass, this, "jm_insert_1", values)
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
JR.defineMethod(WorkFlowEntity.jclass, "jm_insert_1", WorkFlowEntity.jvm_insert_1)

WorkFlowEntity.jvm_delete_2 <- function(this, name, storeName) {
        jcaught1 <- tryCatch({
            keysAndValues <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
            JR.send(keysAndValues, "jm_put_2", JR.get(WorkFlowData.jm_getInstance_0(), "NAME"), name)
            JR.send(keysAndValues, "jm_put_2", JR.get(StoreFrontData.jm_getInstance_0(), "NAME"), storeName)
            JR.sendSuper(WorkFlowEntity.jclass, this, "jm_deleteWhere_1", keysAndValues)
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
JR.defineMethod(WorkFlowEntity.jclass, "jm_delete_2", WorkFlowEntity.jvm_delete_2)

WorkFlowEntity.jvm_get_2 <- function(this, name, storeName) {
        jcaught1 <- tryCatch({
            keysAndValues <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
            JR.send(keysAndValues, "jm_put_2", JR.get(WorkFlowData.jm_getInstance_0(), "NAME"), name)
            JR.send(keysAndValues, "jm_put_2", JR.get(StoreFrontData.jm_getInstance_0(), "NAME"), storeName)
            hashMap <- JR.sendSuper(WorkFlowEntity.jclass, this, "jm_getRow_1", keysAndValues)
            return(JR.send(DbWorkFlowFactory.jm_getInstance_0(), "jm_getInstance_2", this$abeClientInformation, hashMap))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, LicensingException.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "FAILURE"), this, this$METHOD_GET, e)
            }
            JR.throw(e)
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "FAILURE"), this, this$METHOD_GET, e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(WorkFlowEntity.jclass, "jm_get_2", WorkFlowEntity.jvm_get_2)

WorkFlowEntity.jvm_get_1 <- function(this, storeName) {
        jcaught1 <- tryCatch({
            workFlowsVector <- BasicArrayListD.jnew_0()
            keysAndValues <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
            JR.send(keysAndValues, "jm_put_2", JR.get(StoreFrontData.jm_getInstance_0(), "NAME"), storeName)
            hashMapVector <- JR.sendSuper(WorkFlowEntity.jclass, this, "jm_getRows_1", keysAndValues)
            size <- JR.send(hashMapVector, "jm_size_0")
            {
                i <- 0
                while (i < size) {
                workFlowHashMap <- JR.send(hashMapVector, "jm_get_1", i)
                if (!is.null(workFlowHashMap)) {
                    JR.send(workFlowsVector, "jm_add_1", JR.send(DbWorkFlowFactory.jm_getInstance_0(), "jm_getInstance_2", this$abeClientInformation, workFlowHashMap))
                }
                    i <- JR.i32(i + 1)
                }
            }
            return(workFlowsVector)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "FAILURE"), this, this$METHOD_GET, e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(WorkFlowEntity.jclass, "jm_get_1", WorkFlowEntity.jvm_get_1)

WorkFlowEntity.jvm_update_1 <- function(this, updatedValues) {
        jcaught1 <- tryCatch({
            wherekeysAndValues <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
            JR.send(wherekeysAndValues, "jm_put_2", JR.get(WorkFlowData.jm_getInstance_0(), "NAME"), JR.send(updatedValues, "jm_get_1", JR.get(WorkFlowData.jm_getInstance_0(), "NAME")))
            JR.send(wherekeysAndValues, "jm_put_2", JR.get(StoreFrontData.jm_getInstance_0(), "NAME"), JR.send(updatedValues, "jm_get_1", JR.get(StoreFrontData.jm_getInstance_0(), "NAME")))
            JR.sendSuper(WorkFlowEntity.jclass, this, "jm_updateWhere_2", wherekeysAndValues, updatedValues)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "FAILURE"), this, this$METHOD_UPDATE, e)
            }
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(WorkFlowEntity.jclass, "jm_update_1", WorkFlowEntity.jvm_update_1)

WorkFlowEntity.jvm_createTableStatement_0 <- function(this) {
        workFlowData <- WorkFlowData.jm_getInstance_0()
        stringBuffer <- StringMaker.jnew_0()
        JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "CREATE_TABLE")), "jm_append_1", this$tableName), "jm_append_1", JR.get(this$sqlStrings, "START")), "jm_append_1", JR.get(workFlowData, "NAME")), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.get(StoreFrontData.jm_getInstance_0(), "NAME")), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", DynamicObjectData.jstatic_NAME()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.get(workFlowData, "DATA")), "jm_append_1", JR.get(this$sqlTypeStrings, "BLOB_NOT_NULL")), "jm_append_1", JR.get(EntryData.jm_getInstance_0(), "TIMECREATED")), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL")), "jm_append_1", JR.get(EntryData.jm_getInstance_0(), "LASTMODIFIED")), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL")), "jm_append_1", JR.get(this$sqlStrings, "PRIMARY_KEY")), "jm_append_1", JR.get(workFlowData, "NAME")), "jm_append_1", JR.get(this$sqlStrings, "END"))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(WorkFlowEntity.jclass, "jm_createTableStatement_0", WorkFlowEntity.jvm_createTableStatement_0)

WorkFlowEntity.jvm_createTable_0 <- function(this) {
        return(JR.sendSuper(WorkFlowEntity.jclass, this, "jm_createTable_1", JR.send(this, "jm_createTableStatement_0")))
}
JR.defineMethod(WorkFlowEntity.jclass, "jm_createTable_0", WorkFlowEntity.jvm_createTable_0)

WorkFlowEntity.jvm_dropTable_0 <- function(this) {
        return(JR.sendSuper(WorkFlowEntity.jclass, this, "jm_dropTable_0"))
}
JR.defineMethod(WorkFlowEntity.jclass, "jm_dropTable_0", WorkFlowEntity.jvm_dropTable_0)



