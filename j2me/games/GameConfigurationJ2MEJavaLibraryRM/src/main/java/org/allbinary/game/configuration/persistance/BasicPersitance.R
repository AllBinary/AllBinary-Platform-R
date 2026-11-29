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

BasicPersitance.jclass <- JR.newClass("BasicPersitance", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, persistanceStrings = NULL, platformRecordIdUtil = NULL, recordId = NULL, valueList = NULL, idList = NULL), FALSE)
BasicPersitance.jclinitDone <- FALSE
BasicPersitance.jclinit <- function() {
    if (!BasicPersitance.jclinitDone) {
        BasicPersitance.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicPersitance.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$persistanceStrings <- PersistanceStrings.jm_getInstance_0()
    this$platformRecordIdUtil <- PlatformRecordIdUtil.jm_getInstance_0()
    invisible(NULL)
    this$valueList <- BasicArrayListD.jnew_0()
    this$idList <- BasicArrayListD.jnew_0()
    invisible(NULL)
}

BasicPersitance.jinit_1 <- function(this, recordId) {
    JObject.jinit_0(this)
    BasicPersitance.jfields(this)
        this$recordId <- recordId
    invisible(this)
}
BasicPersitance.jnew_1 <- function(jp1) { this <- JR.newObject(BasicPersitance.jclass); BasicPersitance.jinit_1(this, jp1); this }

BasicPersitance.jvm_deleteRecoreStore_1 <- function(this, abeClientInformation) {
        RecordStore.jm_deleteRecordStore_1(JR.send(this, "jm_getRecordId_1", abeClientInformation))
}
JR.defineMethod(BasicPersitance.jclass, "jm_deleteRecoreStore_1", BasicPersitance.jvm_deleteRecoreStore_1)

BasicPersitance.jvm_deleteAll_1 <- function(this, abeClientInformation) {
        size <- JR.send(this$idList, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            integer <- JR.aget(JR.get(this$idList, "objectArray"), index)
            JR.send(this, "jm_delete_2", abeClientInformation, JR.send(integer, "jm_intValue_0"))
                index <- JR.i32(index + 1)
            }
        }
        JR.send(this, "jm_clear_0")
}
JR.defineMethod(BasicPersitance.jclass, "jm_deleteAll_1", BasicPersitance.jvm_deleteAll_1)

BasicPersitance.jvm_delete_2 <- function(this, abeClientInformation, deleteId) {
        recordStore <- NullRecordStore.jstatic_NULL_RECORD_STORE()
        tryCatch({
            jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(this$persistanceStrings, "DELETING_WITH_ID")), "jm_appendint_1", deleteId)), this, JR.get(this$commonStrings, "delete"))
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
                PreLogUtil.jm_put_3(JR.get(this$persistanceStrings, "CLOSING_RECORDSTORE"), this, JR.get(this$commonStrings, "delete"))
                JR.send(recordStore, "jm_closeRecordStore_0")
            }
        })
}
JR.defineMethod(BasicPersitance.jclass, "jm_delete_2", BasicPersitance.jvm_delete_2)

BasicPersitance.jvm_getRecordId_1 <- function(this, abeClientInformation) {
        return(JR.send(this$platformRecordIdUtil, "jm_getRecordId_2", abeClientInformation, this$recordId))
}
JR.defineMethod(BasicPersitance.jclass, "jm_getRecordId_1", BasicPersitance.jvm_getRecordId_1)

BasicPersitance.jvm_getList_0 <- function(this) {
        return(this$valueList)
}
JR.defineMethod(BasicPersitance.jclass, "jm_getList_0", BasicPersitance.jvm_getList_0)

BasicPersitance.jvm_getIds_0 <- function(this) {
        return(this$idList)
}
JR.defineMethod(BasicPersitance.jclass, "jm_getIds_0", BasicPersitance.jvm_getIds_0)

BasicPersitance.jvm_clear_0 <- function(this) {
        JR.send(this$valueList, "jm_clear_0")
        JR.send(this$idList, "jm_clear_0")
}
JR.defineMethod(BasicPersitance.jclass, "jm_clear_0", BasicPersitance.jvm_clear_0)



