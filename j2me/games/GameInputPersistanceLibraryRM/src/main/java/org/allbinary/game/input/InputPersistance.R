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
# package org.allbinary.game.input

#GameInputPersistanceLibrary
InputPersistance.jclass <- JR.newClass("InputPersistance", function() BasicPersitance.jclass, function() list(),
    list(tsUtil = NULL, hashtableUtil = NULL), FALSE)
InputPersistance.jclinitDone <- FALSE
InputPersistance.jclinit <- function() {
    if (!InputPersistance.jclinitDone) {
        InputPersistance.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

InputPersistance.jfields <- function(this) {
    this$tsUtil <- TsUtil.jm_getInstance_0()
    this$hashtableUtil <- HashtableUtil.jm_getInstance_0()
    invisible(NULL)
}

InputPersistance.jinit_1 <- function(this, name) {
        BasicPersitance.jinit_1(this, name)
        InputPersistance.jfields(this)
    invisible(this)
}
InputPersistance.jnew_1 <- function(jp1) { this <- JR.newObject(InputPersistance.jclass); InputPersistance.jinit_1(this, jp1); this }

InputPersistance.jvm_loadAll_1 <- function(this, abeClientInformation) {
        recordStore <- NullRecordStore.jstatic_NULL_RECORD_STORE()
        tryCatch({
            jcaught1 <- tryCatch({
            recordStore <- RecordStore.jm_openRecordStore_2(JR.send(this, "jm_getRecordId_1", abeClientInformation), TRUE)
            recordEnum <- JR.send(recordStore, "jm_enumerateRecords_3", NullRecordFilter.jstatic_NULL_RECORD_FILTER(), NullRecordComparator.jstatic_NULL_RECORD_COMPARATOR(), TRUE)
            gameActionInputId <- 0
            inputId <- 0
            gameActionInput <- NULL
            input <- NULL
            hashtable <- NULL
            gameKeyFactory <- GameKeyMappingFactory.jm_getInstance_0()
            stringBuffer <- StringMaker.jnew_0()
            inputFactory <- InputFactory.jm_getInstance_0()
            smallIntegerSingletonFactory <- SmallIntegerSingletonFactory.jm_getInstance_0()
            stdUtil <- StdUtil.jm_getInstance_0()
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
                    hashtable <- JR.send(stdUtil, "jm_createHashtable_0")
                    value <- 0
                    while (JR.send(inputStream, "jm_available_0") > 0) {
                        gameActionInputIdAsString <- JR.send(inputStream, "jm_readUTF_0")
                        value <- Integer.jm_parseInt_1(gameActionInputIdAsString)
                        gameActionInputId <- value
                        JR.send(inputStream, "jm_readUTF_0")
                        value <- Integer.jm_parseInt_1(JR.send(inputStream, "jm_readUTF_0"))
                        inputId <- value
                        gameActionInput <- JR.send(gameKeyFactory, "jm_getGameKey_1", JR.i32(gameActionInputId))
                        input <- JR.send(inputFactory, "jm_getInstanceById_1", JR.i32(inputId))
                        if (JR.same(input, JR.get(inputFactory, "NO_INPUT")) || is.null(gameActionInput)) {
                            JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
                            if (JR.same(input, JR.get(inputFactory, "NO_INPUT"))) {
                                JR.send(stringBuffer, "jm_append_1", JR.get(this$persistanceStrings, "ERROR_LOADING_ID"))
                                JR.send(stringBuffer, "jm_appendlong_1", inputId)
                                JR.send(stringBuffer, "jm_append_1", JR.get(this$persistanceStrings, "GAME_ACTION_INPUT"))
                                JR.send(stringBuffer, "jm_appendlong_1", gameActionInputId)
                                PreLogUtil.jm_put_3(JR.toString(stringBuffer), this, JR.get(this$persistanceStrings, "LOAD_ALL"))
                            }
                            if (is.null(gameActionInput)) {
                                JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
                                JR.send(stringBuffer, "jm_append_1", JR.get(this$persistanceStrings, "ERROR_LOADING"))
                                JR.send(stringBuffer, "jm_appendlong_1", gameActionInputId)
                                JR.send(stringBuffer, "jm_append_1", JR.get(this$persistanceStrings, "ID"))
                                JR.send(stringBuffer, "jm_appendlong_1", inputId)
                                PreLogUtil.jm_put_3(JR.toString(stringBuffer), this, JR.get(this$persistanceStrings, "LOAD_ALL"))
                            }
                        } else {
                            invisible(NULL)
                        }
                        JR.send(hashtable, "jm_put_2", input, gameActionInput)
                    }
                    JR.send(this$valueList, "jm_add_1", hashtable)
                    JR.send(this$idList, "jm_add_1", JR.send(smallIntegerSingletonFactory, "jm_getAt_1", id))
                } else {
                    invisible(NULL)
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
JR.defineMethod(InputPersistance.jclass, "jm_loadAll_1", InputPersistance.jvm_loadAll_1)

InputPersistance.jvm_save_2 <- function(this, abeClientInformation, hashtable) {
        recordStore <- NullRecordStore.jstatic_NULL_RECORD_STORE()
        tryCatch({
            jcaught1 <- tryCatch({
            stringBuffer <- StringMaker.jnew_0()
            PreLogUtil.jm_put_3(JR.toString(JR.send(JR.send(stringBuffer, "jm_append_1", JR.get(this$persistanceStrings, "SAVING")), "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", hashtable))), this, JR.get(this$commonStrings, "SAVE"))
            recordStore <- RecordStore.jm_openRecordStore_2(JR.send(this, "jm_getRecordId_1", abeClientInformation), TRUE)
            byteArrayOutputStream <- ByteArrayOutputStream.jnew_0()
            outputStream <- DataOutputStream.jnew_1(byteArrayOutputStream)
            gameActionInput <- NULL
            list <- NULL
            input <- NULL
            savedGameBytes <- NULL
            commonSeps <- CommonSeps.jm_getInstance_0()
            smallIntegerSingletonFactory <- SmallIntegerSingletonFactory.jm_getInstance_0()
            inputObjectArray <- JR.send(this$hashtableUtil, "jm_getKeysAsArray_1", hashtable)
            size <- JR.alength(inputObjectArray)
            {
                index <- 0
                while (index < size) {
                gameActionInput <- JR.aget(inputObjectArray, index)
                list <- JR.send(hashtable, "jm_get_1", JR.aget(inputObjectArray, index))
                {
                    index2 <- 0
                    while (index2 < JR.send(list, "jm_size_0")) {
                    gameActionInputIdAsString <- JR.toString(JR.send(smallIntegerSingletonFactory, "jm_getAt_1", JR.send(gameActionInput, "jm_getId_0")))
                    JR.send(outputStream, "jm_writeUTF_1", gameActionInputIdAsString)
                    JR.send(outputStream, "jm_writeUTF_1", JR.get(commonSeps, "EQUALS"))
                    input <- JR.aget(JR.get(list, "objectArray"), index2)
                    inputIdAsString <- JR.toString(JR.send(smallIntegerSingletonFactory, "jm_getAt_1", JR.send(input, "jm_getId_0")))
                    JR.send(outputStream, "jm_writeUTF_1", inputIdAsString)
                        index2 <- JR.i32(index2 + 1)
                    }
                }
                    index <- JR.i32(index + 1)
                }
            }
            savedGameBytes <- JR.send(byteArrayOutputStream, "jm_toByteArray_0")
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
JR.defineMethod(InputPersistance.jclass, "jm_save_2", InputPersistance.jvm_save_2)



