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
# package org.allbinary.game.configuration.persistance

KeyValuePersistance.jclass <- JR.newClass("KeyValuePersistance", function() BasicPersitance.jclass, function() list(),
    list(tsUtil = NULL), FALSE)
KeyValuePersistance.jclinitDone <- FALSE
KeyValuePersistance.jclinit <- function() {
    if (!KeyValuePersistance.jclinitDone) {
        KeyValuePersistance.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

KeyValuePersistance.jfields <- function(this) {
    this$tsUtil <- TsUtil.jm_getInstance_0()
    invisible(NULL)
}

KeyValuePersistance.jinit_1 <- function(this, recordId) {
        BasicPersitance.jinit_1(this, recordId)
        KeyValuePersistance.jfields(this)
    invisible(this)
}
KeyValuePersistance.jnew_1 <- function(jp1) { this <- JR.newObject(KeyValuePersistance.jclass); KeyValuePersistance.jinit_1(this, jp1); this }

KeyValuePersistance.jvm_loadAll_1 <- function(this, abeClientInformation) {
        JR.send(this, "jm_loadAllSize_2", abeClientInformation, 1)
}
JR.defineMethod(KeyValuePersistance.jclass, "jm_loadAll_1", KeyValuePersistance.jvm_loadAll_1)

KeyValuePersistance.jvm_loadAllSize_2 <- function(this, abeClientInformation, size) {
        recordStore <- NullRecordStore.jstatic_NULL_RECORD_STORE()
        tryCatch({
            jcaught1 <- tryCatch({
            recordStore <- RecordStore.jm_openRecordStore_2(JR.send(this, "jm_getRecordId_1", abeClientInformation), TRUE)
            recordEnum <- JR.send(recordStore, "jm_enumerateRecords_3", NullRecordFilter.jstatic_NULL_RECORD_FILTER(), NullRecordComparator.jstatic_NULL_RECORD_COMPARATOR(), TRUE)
            hashtable <- NULL
            name <- NULL
            value <- NULL
            smallIntegerSingletonFactory <- SmallIntegerSingletonFactory.jm_getInstance_0()
            stringBuffer <- StringMaker.jnew_0()
            recordAsBytes <- NULL
            byteArrayInputStream <- NULL
            inputStream <- NULL
            while (JR.send(recordEnum, "jm_hasNextElement_0")) {
                id <- JR.send(recordEnum, "jm_nextRecordId_0")
                JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
                JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(stringBuffer, "jm_append_1", JR.get(this$persistanceStrings, "LOADING_ID")), "jm_appendint_1", id)), this, JR.get(this$persistanceStrings, "LOAD_ALL"))
                recordAsBytes <- JR.send(this$tsUtil, "jm_getRecord_2", recordStore, id)
                if (!is.null(recordAsBytes)) {
                    byteArrayInputStream <- ByteArrayInputStream.jnew_1(recordAsBytes)
                    inputStream <- DataInputStream.jnew_1(byteArrayInputStream)
                    hashtable <- ABHashtable.jnew_0()
                    {
                        index <- 0
                        while (index < size) {
                        name <- JR.send(inputStream, "jm_readUTF_0")
                        JR.send(inputStream, "jm_readUTF_0")
                        value <- JR.send(inputStream, "jm_readUTF_0")
                        JR.send(hashtable, "jm_put_2", name, value)
                            index <- JR.i32(index + 1)
                        }
                    }
                    JR.send(this$valueList, "jm_add_1", hashtable)
                    JR.send(this$idList, "jm_add_1", JR.send(smallIntegerSingletonFactory, "jm_getAt_1", id))
                }
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
        }, finally = {
            if (!is.null(recordStore)) {
                PreLogUtil.jm_put_3(JR.get(this$persistanceStrings, "CLOSING_RECORDSTORE"), this, JR.get(this$persistanceStrings, "LOAD_ALL"))
                JR.send(recordStore, "jm_closeRecordStore_0")
            }
        })
}
JR.defineMethod(KeyValuePersistance.jclass, "jm_loadAllSize_2", KeyValuePersistance.jvm_loadAllSize_2)

KeyValuePersistance.jvm_save_2 <- function(this, abeClientInformation, hashtable) {
        recordStore <- NullRecordStore.jstatic_NULL_RECORD_STORE()
        tryCatch({
            jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(this$persistanceStrings, "SAVING")), "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", hashtable))), this, JR.get(this$commonStrings, "SAVE"))
            recordStore <- RecordStore.jm_openRecordStore_2(JR.send(this, "jm_getRecordId_1", abeClientInformation), TRUE)
            byteArrayOutputStream <- ByteArrayOutputStream.jnew_0()
            outputStream <- DataOutputStream.jnew_1(byteArrayOutputStream)
            value <- NULL
            commonSeps <- CommonSeps.jm_getInstance_0()
            objectArray <- JR.send(HashtableUtil.jm_getInstance_0(), "jm_getKeysAsArray_1", hashtable)
            anyType <- NULL
            size <- JR.alength(objectArray)
            {
                index <- 0
                while (index < size) {
                JR.send(outputStream, "jm_writeUTF_1", JR.aget(objectArray, index))
                JR.send(outputStream, "jm_writeUTF_1", JR.get(commonSeps, "EQUALS"))
                anyType <- JR.aget(objectArray, index)
                value <- JR.send(hashtable, "jm_get_1", anyType)
                JR.send(outputStream, "jm_writeUTF_1", value)
                    index <- JR.i32(index + 1)
                }
            }
            tsUtil <- TsUtil.jm_getInstance_0()
            savedGameBytes <- JR.send(tsUtil, "jm_getByteArray_1", JR.toString(byteArrayOutputStream))
            JR.send(recordStore, "jm_addRecord_3", savedGameBytes, 0, JR.alength(savedGameBytes))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
        }, finally = {
            if (!is.null(recordStore)) {
                PreLogUtil.jm_put_3(JR.get(this$persistanceStrings, "CLOSING_RECORDSTORE"), this, JR.get(this$commonStrings, "SAVE"))
                JR.send(recordStore, "jm_closeRecordStore_0")
            }
        })
}
JR.defineMethod(KeyValuePersistance.jclass, "jm_save_2", KeyValuePersistance.jvm_save_2)

KeyValuePersistance.jvm_get_1 <- function(this, index) {
        hashtable <- JR.aget(JR.get(this$valueList, "objectArray"), index)
        return(hashtable)
}
JR.defineMethod(KeyValuePersistance.jclass, "jm_get_1", KeyValuePersistance.jvm_get_1)



