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

#GameInputNoPersistanceLibrary
InputPersistance.jclass <- JR.newClass("InputPersistance", function() BasicPersitance.jclass, function() list(),
    list(hashtableUtil = NULL), FALSE)
InputPersistance.jclinitDone <- FALSE
InputPersistance.jclinit <- function() {
    if (!InputPersistance.jclinitDone) {
        InputPersistance.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

InputPersistance.jfields <- function(this) {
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
        recordStore <- RecordStore.jm_openRecordStore_2(JR.send(this, "jm_getRecordId_1", abeClientInformation), TRUE)
        recordEnum <- JR.send(recordStore, "jm_enumerateRecords_3", NullRecordFilter.jstatic_NULL_RECORD_FILTER(), NullRecordComparator.jstatic_NULL_RECORD_COMPARATOR(), TRUE)
        hashtable <- NULL
        stringBuffer <- StringMaker.jnew_0()
        smallIntegerSingletonFactory <- SmallIntegerSingletonFactory.jm_getInstance_0()
        id <- 0
        while (JR.send(recordEnum, "jm_hasNextElement_0")) {
            id <- JR.send(recordEnum, "jm_nextRecordId_0")
            JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
            JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(stringBuffer, "jm_append_1", JR.get(this$persistanceStrings, "LOADING_ID")), "jm_appendint_1", id)), this, JR.get(this$persistanceStrings, "LOAD_ALL"))
            hashtable <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashtable_0")
            JR.send(this$valueList, "jm_add_1", hashtable)
            JR.send(this$idList, "jm_add_1", JR.send(smallIntegerSingletonFactory, "jm_getAt_1", id))
        }
        JR.send(recordStore, "jm_closeRecordStore_0")
}
JR.defineMethod(InputPersistance.jclass, "jm_loadAll_1", InputPersistance.jvm_loadAll_1)

InputPersistance.jvm_save_2 <- function(this, abeClientInformation, hashtable) {
        PreLogUtil.jm_put_3(JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(this$persistanceStrings, "NOT_SAVING")), "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", hashtable))), this, JR.get(this$commonStrings, "SAVE"))
        recordStore <- RecordStore.jm_openRecordStore_2(JR.send(this, "jm_getRecordId_1", abeClientInformation), TRUE)
        gameActionInput <- NULL
        list <- NULL
        input <- NULL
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
                input <- JR.send(list, "jm_get_1", index2)
                    index2 <- JR.i32(index2 + 1)
                }
            }
                index <- JR.i32(index + 1)
            }
        }
        JR.send(recordStore, "jm_closeRecordStore_0")
}
JR.defineMethod(InputPersistance.jclass, "jm_save_2", InputPersistance.jvm_save_2)



