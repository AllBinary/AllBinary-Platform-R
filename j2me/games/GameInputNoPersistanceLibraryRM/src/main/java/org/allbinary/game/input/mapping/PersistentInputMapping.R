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
# package org.allbinary.game.input.mapping

#GameInputNoPersistanceLibrary
PersistentInputMapping.jclass <- JR.newClass("PersistentInputMapping", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, enumerationUtil = NULL, inputMapping = NULL, inputMappingEventListenerInterface = NULL, inputPersistance = NULL, inputMappingEvent = NULL), FALSE)
PersistentInputMapping.jcell_instance <- NULL
PersistentInputMapping.jclinitDone <- FALSE
PersistentInputMapping.jclinit <- function() {
    if (!PersistentInputMapping.jclinitDone) {
        PersistentInputMapping.jclinitDone <<- TRUE
        PersistentInputMapping.jcell_instance <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
PersistentInputMapping.jstatic_instance <- function() { PersistentInputMapping.jclinit(); PersistentInputMapping.jcell_instance }
PersistentInputMapping.jsetstatic_instance <- function(jvalue) { PersistentInputMapping.jclinit(); PersistentInputMapping.jcell_instance <<- jvalue; invisible(jvalue) }

PersistentInputMapping.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$enumerationUtil <- EnumerationUtil.jm_getInstance_0()
    this$inputMapping <- InputToGameKeyMapping.jnew_0()
    this$inputMappingEventListenerInterface <- NullInputMappingEventListener.jstatic_NULL_INPUT_MAPPING_EVENT_LISTENER()
    invisible(NULL)
    this$inputMappingEvent <- InputMappingEvent.jnew_1(this)
    invisible(NULL)
}

PersistentInputMapping.jinit_1 <- function(this, name) {
    JObject.jinit_0(this)
    PersistentInputMapping.jfields(this)
        this$inputPersistance <- InputPersistance.jnew_1(name)
    invisible(this)
}
PersistentInputMapping.jnew_1 <- function(jp1) { this <- JR.newObject(PersistentInputMapping.jclass); PersistentInputMapping.jinit_1(this, jp1); this }

PersistentInputMapping.jm_getNullInstance_0 <- function() {
        if (JR.same(PersistentInputMapping.jstatic_instance(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            PersistentInputMapping.jsetstatic_instance(PersistentInputMapping.jnew_1(JR.get(GamePersistanceStrings.jm_getInstance_0(), "SAVED_INPUT_CONFIGURATION_RECORD_ID")))
        }
        return(PersistentInputMapping.jstatic_instance())
}

PersistentInputMapping.jvm_getTotalMapped_0 <- function(this) {
        return(JR.send(JR.send(JR.send(this, "jm_getInputMapping_0"), "jm_getHashtable_0"), "jm_size_0"))
}
JR.defineMethod(PersistentInputMapping.jclass, "jm_getTotalMapped_0", PersistentInputMapping.jvm_getTotalMapped_0)

PersistentInputMapping.jvm_isDefaultNew_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(PersistentInputMapping.jclass, "jm_isDefaultNew_0", PersistentInputMapping.jvm_isDefaultNew_0)

PersistentInputMapping.jvm_getDefault_0 <- function(this) {
        return(InputToGameKeyMapping.jm_getNullInstance_0())
}
JR.defineMethod(PersistentInputMapping.jclass, "jm_getDefault_0", PersistentInputMapping.jvm_getDefault_0)

PersistentInputMapping.jvm_setDefault_1 <- function(this, abeClientInformation) {
        JR.send(JR.send(this, "jm_getInputMapping_0"), "jm_removeAll_0")
        JR.send(JR.send(this, "jm_getInputMapping_0"), "jm_addMapping_1", JR.send(this, "jm_getDefault_0"))
        JR.send(this, "jm_save_1", abeClientInformation)
}
JR.defineMethod(PersistentInputMapping.jclass, "jm_setDefault_1", PersistentInputMapping.jvm_setDefault_1)

PersistentInputMapping.jvm_update_1 <- function(this, abeClientInformation) {
        JR.send(this$inputPersistance, "jm_deleteAll_1", abeClientInformation)
        JR.send(this, "jm_save_1", abeClientInformation)
}
JR.defineMethod(PersistentInputMapping.jclass, "jm_update_1", PersistentInputMapping.jvm_update_1)

PersistentInputMapping.jvm_save_1 <- function(this, abeClientInformation) {
        JR.send(this$inputPersistance, "jm_save_2", abeClientInformation, JR.send(JR.send(this, "jm_getInputMapping_0"), "jm_getHashtable_0"))
        JR.send(this$inputMappingEvent, "jm_setInputToGameKeyMapping_1", JR.send(this, "jm_getInputMapping_0"))
        if (!is.null(JR.send(this, "jm_getInputMappingEventListenerInterface_0"))) {
            JR.send(JR.send(this, "jm_getInputMappingEventListenerInterface_0"), "jm_onInputMappingEvent_1", this$inputMappingEvent)
        }
}
JR.defineMethod(PersistentInputMapping.jclass, "jm_save_1", PersistentInputMapping.jvm_save_1)

PersistentInputMapping.jvm_init_1 <- function(this, abeClientInformation) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "INIT"))
        jcaught1 <- tryCatch({
            JR.send(this$inputPersistance, "jm_loadAll_1", abeClientInformation)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            PreLogUtil.jm_putOE_4(JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "INIT"), e)
            JR.send(this$inputPersistance, "jm_deleteRecoreStore_1", abeClientInformation)
            JR.send(this, "jm_setDefault_1", abeClientInformation)
            JR.send(this$inputPersistance, "jm_loadAll_1", abeClientInformation)
            } else JR.throw(jcaught1)
        }
        list <- JR.send(this$inputPersistance, "jm_getList_0")
        totalMappedTo <- 0
        size <- JR.send(list, "jm_size_0")
        hashtable <- NULL
        enumeration <- NULL
        mappedToInput <- NULL
        gameActionInput <- NULL
        {
            index <- 0
            while (index < size) {
            hashtable <- JR.aget(JR.get(list, "objectArray"), index)
            enumeration <- JR.send(hashtable, "jm_keys_0")
            while (JR.send(this$enumerationUtil, "jm_hasMoreElements_1", enumeration)) {
                mappedToInput <- JR.send(this$enumerationUtil, "jm_nextElement_1", enumeration)
                gameActionInput <- JR.send(hashtable, "jm_get_1", mappedToInput)
                totalMappedTo <- JR.i32(totalMappedTo + 1)
                JR.send(JR.send(this, "jm_getInputMapping_0"), "jm_add_2", gameActionInput, mappedToInput)
            }
                index <- JR.i32(index + 1)
            }
        }
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", "End - Total Loaded Keys Mapped: ")
        JR.send(stringBuffer, "jm_appendint_1", JR.send(this, "jm_getTotalMapped_0"))
        JR.send(stringBuffer, "jm_append_1", " to: ")
        JR.send(stringBuffer, "jm_appendint_1", totalMappedTo)
        JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, JR.get(this$commonStrings, "INIT"))
}
JR.defineMethod(PersistentInputMapping.jclass, "jm_init_1", PersistentInputMapping.jvm_init_1)

PersistentInputMapping.jvm_setInputMappingEventListenerInterface_1 <- function(this, inputMappingEventListenerInterface) {
        this$inputMappingEventListenerInterface <- inputMappingEventListenerInterface
}
JR.defineMethod(PersistentInputMapping.jclass, "jm_setInputMappingEventListenerInterface_1", PersistentInputMapping.jvm_setInputMappingEventListenerInterface_1)

PersistentInputMapping.jvm_getInputMappingEventListenerInterface_0 <- function(this) {
        return(this$inputMappingEventListenerInterface)
}
JR.defineMethod(PersistentInputMapping.jclass, "jm_getInputMappingEventListenerInterface_0", PersistentInputMapping.jvm_getInputMappingEventListenerInterface_0)

PersistentInputMapping.jvm_getInputMapping_0 <- function(this) {
        return(this$inputMapping)
}
JR.defineMethod(PersistentInputMapping.jclass, "jm_getInputMapping_0", PersistentInputMapping.jvm_getInputMapping_0)

PersistentInputMapping.jvm_isDelete_1 <- function(this, input) {
        JR.throw(Exception.jnew_1(JR.get(this$commonStrings, "NOT_IMPLEMENTED")))
}
JR.defineMethod(PersistentInputMapping.jclass, "jm_isDelete_1", PersistentInputMapping.jvm_isDelete_1)

PersistentInputMapping.jvm_isSystemInput_1 <- function(this, input) {
        JR.throw(Exception.jnew_1(JR.get(this$commonStrings, "NOT_IMPLEMENTED")))
}
JR.defineMethod(PersistentInputMapping.jclass, "jm_isSystemInput_1", PersistentInputMapping.jvm_isSystemInput_1)



