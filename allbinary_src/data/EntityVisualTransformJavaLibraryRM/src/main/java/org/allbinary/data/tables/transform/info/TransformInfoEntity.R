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
# package org.allbinary.data.tables.transform.info

TransformInfoEntity.jclass <- JR.newClass("TransformInfoEntity", function() AbSqlBean.jclass, function() list(TransformInfoEntityInterface.jclass),
    list(logUtil = NULL, tableName = NULL, abeClientInformation = NULL, transformInfoFactoryInterface = NULL, transformInfoObjectConfigAndManipulatorFactoryInterface = NULL, transformInfoObjectConfigGeneratorFactoryInterface = NULL), FALSE)
TransformInfoEntity.jclinitDone <- FALSE
TransformInfoEntity.jclinit <- function() {
    if (!TransformInfoEntity.jclinitDone) {
        TransformInfoEntity.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TransformInfoEntity.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$tableName <- "transforminfo"
    this$abeClientInformation <- ServiceClientInformationInterfaceFactory.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

TransformInfoEntity.jinit_3 <- function(this, transformInfoObjectConfigGeneratorFactoryInterface, transformInfoObjectConfigAndManipulatorFactoryInterface, transformInfoFactoryInterface) {
        AbSqlBean.jinit_1(this, UserDbInitInfo.jnew_0())
        TransformInfoEntity.jfields(this)
        JR.send(this, "jm_setTableName_1", this$tableName)
        this$transformInfoObjectConfigGeneratorFactoryInterface <- transformInfoObjectConfigGeneratorFactoryInterface
        this$transformInfoObjectConfigAndManipulatorFactoryInterface <- transformInfoObjectConfigAndManipulatorFactoryInterface
        this$transformInfoFactoryInterface <- transformInfoFactoryInterface
    invisible(this)
}
TransformInfoEntity.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(TransformInfoEntity.jclass); TransformInfoEntity.jinit_3(this, jp1, jp2, jp3); this }

TransformInfoEntity.jvm_insert_1 <- function(this, values) {
        jcaught1 <- tryCatch({
            JR.sendSuper(TransformInfoEntity.jclass, this, "jm_insert_1", values)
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
JR.defineMethod(TransformInfoEntity.jclass, "jm_insert_1", TransformInfoEntity.jvm_insert_1)

TransformInfoEntity.jvm_delete_1 <- function(this, value) {
        jcaught1 <- tryCatch({
            JR.sendSuper(TransformInfoEntity.jclass, this, "jm_deleteWhere_2", JR.get(TransformInfoData.jm_getInstance_0(), "NAME"), value)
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
JR.defineMethod(TransformInfoEntity.jclass, "jm_delete_1", TransformInfoEntity.jvm_delete_1)

TransformInfoEntity.jvm_get_3 <- function(this, name, propertiesHashMap, pageContext) {
        transformInfoData <- TransformInfoData.jm_getInstance_0()
        keysAndValues <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(keysAndValues, "jm_put_2", JR.get(transformInfoData, "NAME"), name)
        hashMap <- JR.sendSuper(TransformInfoEntity.jclass, this, "jm_getRow_1", keysAndValues)
        if (!is.null(hashMap)) {
            anyType <- JR.send(hashMap, "jm_get_1", JR.get(transformInfoData, "OBJECTCONFIG"))
            if (!is.null(anyType)) {
                string <- anyType
                JR.send(hashMap, "jm_put_2", JR.get(transformInfoData, "OBJECTCONFIG"), JR.newString(Encoder.jm_decode_1(string)))
            }
            objectData <- JR.send(hashMap, "jm_get_1", JR.get(transformInfoData, "DATA"))
            if (!is.null(objectData)) {
                string <- objectData
                JR.send(hashMap, "jm_put_2", JR.get(transformInfoData, "DATA"), JR.newString(Encoder.jm_decode_1(string)))
            }
            return(JR.send(this$transformInfoFactoryInterface, "jm_getInstance_3", hashMap, propertiesHashMap, pageContext))
        } else {
            return(NULL)
        }
}
JR.defineMethod(TransformInfoEntity.jclass, "jm_get_3", TransformInfoEntity.jvm_get_3)

TransformInfoEntity.jvm_getObjectConfigs_1 <- function(this, storeName) {
        objectConfigVector <- BasicArrayListD.jnew_0()
        objectConfigColumnVector <- JR.send(this, "jm_getColumnWhere_3", JR.get(TransformInfoData.jm_getInstance_0(), "OBJECTCONFIG"), JR.get(StoreFrontData.jm_getInstance_0(), "NAME"), storeName)
        size <- JR.send(objectConfigColumnVector, "jm_size_0")
        {
            i <- 0
            while (i < size) {
            objectConfigString <- JR.send(objectConfigColumnVector, "jm_get_1", i)
            objectConfigString <- JR.newString(Encoder.jm_decode_1(objectConfigString))
            JR.send(objectConfigVector, "jm_add_1", JR.send(this$transformInfoObjectConfigAndManipulatorFactoryInterface, "jm_getInstance_3", this$abeClientInformation, this, DomDocumentHelper.jm_create_1(objectConfigString)))
                i <- JR.i32(i + 1)
            }
        }
        return(objectConfigVector)
}
JR.defineMethod(TransformInfoEntity.jclass, "jm_getObjectConfigs_1", TransformInfoEntity.jvm_getObjectConfigs_1)

TransformInfoEntity.jvm_getNames_1 <- function(this, storeName) {
        viewNameVector <- BasicArrayListD.jnew_0()
        columnVector <- JR.send(this, "jm_getColumnWhere_3", JR.get(TransformInfoData.jm_getInstance_0(), "NAME"), JR.get(StoreFrontData.jm_getInstance_0(), "NAME"), storeName)
        size <- JR.send(columnVector, "jm_size_0")
        {
            i <- 0
            while (i < size) {
            viewNameString <- JR.send(columnVector, "jm_get_1", i)
            JR.send(viewNameVector, "jm_add_1", viewNameString)
                i <- JR.i32(i + 1)
            }
        }
        return(viewNameVector)
}
JR.defineMethod(TransformInfoEntity.jclass, "jm_getNames_1", TransformInfoEntity.jvm_getNames_1)

TransformInfoEntity.jvm_createTableStatement_0 <- function(this) {
        transformInfoData <- TransformInfoData.jm_getInstance_0()
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "CREATE_TABLE"))
        JR.send(stringBuffer, "jm_append_1", this$tableName)
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "START"))
        JR.send(stringBuffer, "jm_append_1", JR.get(transformInfoData, "NAME"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(StoreFrontData.jm_getInstance_0(), "NAME"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(transformInfoData, "OBJECTFILENAME"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(transformInfoData, "OBJECT"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "BLOB_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(transformInfoData, "OBJECTCONFIGFILENAME"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(transformInfoData, "OBJECTCONFIG"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "BLOB_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(transformInfoData, "TEMPLATEFILENAME"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(transformInfoData, "TEMPLATE"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "BLOB_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(transformInfoData, "DATAFILENAME"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(transformInfoData, "DATA"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "BLOB_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(EntryData.jm_getInstance_0(), "LASTMODIFIED"))
        JR.send(stringBuffer, "jm_append_1", JR.get(EntryData.jm_getInstance_0(), "TIMECREATED"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "PRIMARY_KEY"))
        JR.send(stringBuffer, "jm_append_1", JR.get(transformInfoData, "NAME"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "END"))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(TransformInfoEntity.jclass, "jm_createTableStatement_0", TransformInfoEntity.jvm_createTableStatement_0)

TransformInfoEntity.jvm_createTable_0 <- function(this) {
        return(JR.sendSuper(TransformInfoEntity.jclass, this, "jm_createTable_1", JR.send(this, "jm_createTableStatement_0")))
}
JR.defineMethod(TransformInfoEntity.jclass, "jm_createTable_0", TransformInfoEntity.jvm_createTable_0)

TransformInfoEntity.jvm_update_1 <- function(this, updatedValues) {
        JR.sendSuper(TransformInfoEntity.jclass, this, "jm_updateWhere_3", JR.get(TransformInfoData.jm_getInstance_0(), "NAME"), JR.send(updatedValues, "jm_get_1", JR.get(TransformInfoData.jm_getInstance_0(), "NAME")), updatedValues)
}
JR.defineMethod(TransformInfoEntity.jclass, "jm_update_1", TransformInfoEntity.jvm_update_1)

TransformInfoEntity.jvm_dropTable_0 <- function(this) {
        return(JR.sendSuper(TransformInfoEntity.jclass, this, "jm_dropTable_0"))
}
JR.defineMethod(TransformInfoEntity.jclass, "jm_dropTable_0", TransformInfoEntity.jvm_dropTable_0)



