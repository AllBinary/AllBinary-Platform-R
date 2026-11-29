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
# package org.allbinary.game.score

HighScoreNamePersistanceSingleton.jclass <- JR.newClass("HighScoreNamePersistanceSingleton", function() JObject.jclass, function() list(),
    list(logUtil = NULL, tsUtil = NULL, commonStrings = NULL, platformRecordIdUtil = NULL, RECORD_ID = NULL, name = NULL, nameBasicArrayList = NULL), FALSE)
HighScoreNamePersistanceSingleton.jcell_SINGLETON <- NULL
HighScoreNamePersistanceSingleton.jclinitDone <- FALSE
HighScoreNamePersistanceSingleton.jclinit <- function() {
    if (!HighScoreNamePersistanceSingleton.jclinitDone) {
        HighScoreNamePersistanceSingleton.jclinitDone <<- TRUE
        HighScoreNamePersistanceSingleton.jcell_SINGLETON <<- HighScoreNamePersistanceSingleton.jnew_0()
    }
    invisible(NULL)
}
HighScoreNamePersistanceSingleton.jstatic_SINGLETON <- function() { HighScoreNamePersistanceSingleton.jclinit(); HighScoreNamePersistanceSingleton.jcell_SINGLETON }
HighScoreNamePersistanceSingleton.jsetstatic_SINGLETON <- function(jvalue) { HighScoreNamePersistanceSingleton.jclinit(); HighScoreNamePersistanceSingleton.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

HighScoreNamePersistanceSingleton.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$tsUtil <- TsUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$platformRecordIdUtil <- PlatformRecordIdUtil.jm_getInstance_0()
    this$RECORD_ID <- "_SN"
    this$name <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
    this$nameBasicArrayList <- BasicArrayListD.jnew_0()
    invisible(NULL)
}
HighScoreNamePersistanceSingleton.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    HighScoreNamePersistanceSingleton.jfields(this)
    invisible(this)
}
HighScoreNamePersistanceSingleton.jnew_0 <- function() { this <- JR.newObject(HighScoreNamePersistanceSingleton.jclass); HighScoreNamePersistanceSingleton.jinit_0(this); this }

HighScoreNamePersistanceSingleton.jm_getInstance_0 <- function() {
        return(HighScoreNamePersistanceSingleton.jstatic_SINGLETON())
}

HighScoreNamePersistanceSingleton.jvm_clear_0 <- function(this) {
        this$name <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
}
JR.defineMethod(HighScoreNamePersistanceSingleton.jclass, "jm_clear_0", HighScoreNamePersistanceSingleton.jvm_clear_0)

HighScoreNamePersistanceSingleton.jvm_deleteAll_2 <- function(this, abeClientInformation, gameInfo) {
        size <- JR.send(this$nameBasicArrayList, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            integer <- JR.aget(JR.get(this$nameBasicArrayList, "objectArray"), index)
            JR.send(this, "jm_delete_3", abeClientInformation, gameInfo, JR.send(integer, "jm_intValue_0"))
                index <- JR.i32(index + 1)
            }
        }
        JR.send(this, "jm_clear_0")
}
JR.defineMethod(HighScoreNamePersistanceSingleton.jclass, "jm_deleteAll_2", HighScoreNamePersistanceSingleton.jvm_deleteAll_2)

HighScoreNamePersistanceSingleton.jvm_getRecordId_1 <- function(this, abeClientInformation) {
        return(JR.send(this$platformRecordIdUtil, "jm_getRecordId_2", abeClientInformation, this$RECORD_ID))
}
JR.defineMethod(HighScoreNamePersistanceSingleton.jclass, "jm_getRecordId_1", HighScoreNamePersistanceSingleton.jvm_getRecordId_1)

HighScoreNamePersistanceSingleton.jvm_delete_3 <- function(this, abeClientInformation, gameInfo, deleteId) {
        recordStore <- NullRecordStore.jstatic_NULL_RECORD_STORE()
        tryCatch({
            jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Deleting: "), "jm_appendint_1", deleteId)), this, JR.get(this$commonStrings, "delete"))
            recordStore <- RecordStore.jm_openRecordStore_2(JR.send(this, "jm_getRecordId_1", abeClientInformation), TRUE)
            JR.send(recordStore, "jm_deleteRecord_1", deleteId)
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
                PreLogUtil.jm_put_3("Closing RecordStore", this, JR.get(this$commonStrings, "delete"))
                JR.send(recordStore, "jm_closeRecordStore_0")
            }
        })
}
JR.defineMethod(HighScoreNamePersistanceSingleton.jclass, "jm_delete_3", HighScoreNamePersistanceSingleton.jvm_delete_3)

HighScoreNamePersistanceSingleton.jvm_getIds_0 <- function(this) {
        return(this$nameBasicArrayList)
}
JR.defineMethod(HighScoreNamePersistanceSingleton.jclass, "jm_getIds_0", HighScoreNamePersistanceSingleton.jvm_getIds_0)

HighScoreNamePersistanceSingleton.jvm_load_2 <- function(this, abeClientInformation, gameInfo) {
        recordStore <- NullRecordStore.jstatic_NULL_RECORD_STORE()
        tryCatch({
            jcaught1 <- tryCatch({
            if (JR.same(this$name, JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))) {
                LOADING_ID <- "Loading id: "
                recordStore <- RecordStore.jm_openRecordStore_2(JR.send(this, "jm_getRecordId_1", abeClientInformation), TRUE)
                recordEnum <- JR.send(recordStore, "jm_enumerateRecords_3", NullRecordFilter.jstatic_NULL_RECORD_FILTER(), NullRecordComparator.jstatic_NULL_RECORD_COMPARATOR(), TRUE)
                smallIntegerSingletonFactory <- SmallIntegerSingletonFactory.jm_getInstance_0()
                recordAsBytes <- NULL
                byteArrayInputStream <- NULL
                inputStream <- NULL
                while (JR.send(recordEnum, "jm_hasNextElement_0")) {
                    id <- JR.send(recordEnum, "jm_nextRecordId_0")
                    JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", LOADING_ID), "jm_appendint_1", id)), this, JR.get(this$commonStrings, "LOAD"))
                    recordAsBytes <- JR.send(this$tsUtil, "jm_getRecord_2", recordStore, id)
                    byteArrayInputStream <- ByteArrayInputStream.jnew_1(recordAsBytes)
                    inputStream <- DataInputStream.jnew_1(byteArrayInputStream)
                    while (JR.send(inputStream, "jm_available_0") > 0) {
                        this$name <- JR.send(inputStream, "jm_readUTF_0")
                    }
                    JR.send(this$nameBasicArrayList, "jm_add_1", JR.send(smallIntegerSingletonFactory, "jm_getAt_1", id))
                }
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this, "jm_save_3", abeClientInformation, gameInfo, this$name)
            JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(this$commonStrings, "EXCEPTION_LABEL")), "jm_append_1", JR.send(ExceptionUtil.jm_getInstance_0(), "jm_getStackTrace_1", e))), this, JR.get(this$commonStrings, "LOAD"))
            } else JR.throw(jcaught1)
        }
        }, finally = {
            jcaught2 <- tryCatch({
                if (!is.null(recordStore)) {
                    PreLogUtil.jm_put_3("Closing RecordStore", this, JR.get(this$commonStrings, "LOAD"))
                    JR.send(recordStore, "jm_closeRecordStore_0")
                }
                NULL
            }, error = function(jerror) JR.caught(jerror))
            if (!is.null(jcaught2)) {
                if (JR.instanceOf(jcaught2, RecordStoreException.jclass)) {
                    e <- jcaught2
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "LOAD"), e)
                } else JR.throw(jcaught2)
            }
        })
        return(this$name)
}
JR.defineMethod(HighScoreNamePersistanceSingleton.jclass, "jm_load_2", HighScoreNamePersistanceSingleton.jvm_load_2)

HighScoreNamePersistanceSingleton.jvm_save_3 <- function(this, abeClientInformation, gameInfo, name) {
        recordStore <- NullRecordStore.jstatic_NULL_RECORD_STORE()
        tryCatch({
            jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Saving: "), "jm_append_1", name)), this, JR.get(this$commonStrings, "SAVE"))
            recordStore <- RecordStore.jm_openRecordStore_2(JR.send(this, "jm_getRecordId_1", abeClientInformation), TRUE)
            byteArrayOutputStream <- ByteArrayOutputStream.jnew_0()
            outputStream <- DataOutputStream.jnew_1(byteArrayOutputStream)
            JR.send(outputStream, "jm_writeUTF_1", name)
            savedGameBytes <- JR.send(byteArrayOutputStream, "jm_toByteArray_0")
            JR.send(recordStore, "jm_addRecord_3", savedGameBytes, 0, JR.alength(savedGameBytes))
            this$name <- name
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "SAVE"), e)
            } else JR.throw(jcaught1)
        }
        }, finally = {
            jcaught2 <- tryCatch({
                if (!is.null(recordStore)) {
                    PreLogUtil.jm_put_3("Closing RecordStore", this, JR.get(this$commonStrings, "SAVE"))
                    JR.send(recordStore, "jm_closeRecordStore_0")
                }
                NULL
            }, error = function(jerror) JR.caught(jerror))
            if (!is.null(jcaught2)) {
                if (JR.instanceOf(jcaught2, RecordStoreException.jclass)) {
                    e <- jcaught2
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "SAVE"), e)
                } else JR.throw(jcaught2)
            }
        })
}
JR.defineMethod(HighScoreNamePersistanceSingleton.jclass, "jm_save_3", HighScoreNamePersistanceSingleton.jvm_save_3)



