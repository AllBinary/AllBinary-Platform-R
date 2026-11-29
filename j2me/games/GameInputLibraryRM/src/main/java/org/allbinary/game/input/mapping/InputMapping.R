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

InputMapping.jclass <- JR.newClass("InputMapping", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, hashtable = NULL, mappedList = NULL), FALSE)
InputMapping.jclinitDone <- FALSE
InputMapping.jclinit <- function() {
    if (!InputMapping.jclinitDone) {
        InputMapping.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

InputMapping.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$hashtable <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashtable_0")
    this$mappedList <- BasicArrayListD.jnew_0()
    invisible(NULL)
}

InputMapping.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    InputMapping.jfields(this)
    invisible(this)
}
InputMapping.jnew_0 <- function() { this <- JR.newObject(InputMapping.jclass); InputMapping.jinit_0(this); this }

InputMapping.jvm_getTotalMapped_0 <- function(this) {
        return(JR.send(this$hashtable, "jm_size_0"))
}
JR.defineMethod(InputMapping.jclass, "jm_getTotalMapped_0", InputMapping.jvm_getTotalMapped_0)

InputMapping.jvm_isDefaultNew_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(InputMapping.jclass, "jm_isDefaultNew_0", InputMapping.jvm_isDefaultNew_0)

InputMapping.jvm_getDefault_0 <- function(this) {
        return(InputToGameKeyMapping.jm_getNullInstance_0())
}
JR.defineMethod(InputMapping.jclass, "jm_getDefault_0", InputMapping.jvm_getDefault_0)

InputMapping.jvm_removeAll_0 <- function(this) {
        JR.send(this$hashtable, "jm_clear_0")
        JR.send(this$mappedList, "jm_clear_0")
}
JR.defineMethod(InputMapping.jclass, "jm_removeAll_0", InputMapping.jvm_removeAll_0)

InputMapping.jvm_remove_2 <- function(this, input, mappedToInput) {
        stringBuffer <- StringMaker.jnew_0()
        stringUtil <- StringUtil.jm_getInstance_0()
        JR.send(stringBuffer, "jm_append_1", JR.get(CommonLabels.jm_getInstance_0(), "START_LABEL"))
        JR.send(stringBuffer, "jm_append_1", JR.send(stringUtil, "jm_toString_1", input))
        JR.send(stringBuffer, "jm_append_1", " == ")
        JR.send(stringBuffer, "jm_append_1", JR.send(stringUtil, "jm_toString_1", mappedToInput))
        JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "InputMapping::remove")
        list <- JR.send(this, "jm_getMappedInput_1", input)
        if (JR.send(list, "jm_contains_1", mappedToInput)) {
            JR.send(list, "jm_remove_1", mappedToInput)
            JR.send(this$mappedList, "jm_remove_1", mappedToInput)
            JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
            JR.send(stringBuffer, "jm_append_1", "Removed: ")
            JR.send(stringBuffer, "jm_append_1", JR.send(stringUtil, "jm_toString_1", input))
            JR.send(stringBuffer, "jm_append_1", " == ")
            JR.send(stringBuffer, "jm_append_1", JR.send(stringUtil, "jm_toString_1", mappedToInput))
            JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "InputMapping::remove")
        } else {
            JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
            JR.send(stringBuffer, "jm_append_1", "Not Deleted: ")
            JR.send(stringBuffer, "jm_append_1", JR.send(stringUtil, "jm_toString_1", input))
            JR.send(stringBuffer, "jm_append_1", " == ")
            JR.send(stringBuffer, "jm_append_1", JR.send(stringUtil, "jm_toString_1", mappedToInput))
            JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "InputMapping::remove")
        }
}
JR.defineMethod(InputMapping.jclass, "jm_remove_2", InputMapping.jvm_remove_2)

InputMapping.jvm_addMapping_1 <- function(this, inputToGameKeyMapping) {
        JR.throw(Exception.jnew_1(JR.get(this$commonStrings, "NOT_IMPLEMENTED")))
}
JR.defineMethod(InputMapping.jclass, "jm_addMapping_1", InputMapping.jvm_addMapping_1)

InputMapping.jvm_add_2 <- function(this, input, mappedToInput) {
        list <- JR.send(this, "jm_getMappedInput_1", input)
        if (!JR.send(list, "jm_contains_1", mappedToInput)) {
            JR.send(list, "jm_add_1", mappedToInput)
            JR.send(this$mappedList, "jm_add_1", mappedToInput)
        }
}
JR.defineMethod(InputMapping.jclass, "jm_add_2", InputMapping.jvm_add_2)

InputMapping.jvm_isMapped_1 <- function(this, input) {
        return(JR.send(this$mappedList, "jm_contains_1", input))
}
JR.defineMethod(InputMapping.jclass, "jm_isMapped_1", InputMapping.jvm_isMapped_1)

InputMapping.jvm_getMappedInput_1 <- function(this, id) {
        mappingInputCanBeNullList <- JR.send(this$hashtable, "jm_get_1", id)
        if (is.null(mappingInputCanBeNullList)) {
            list <- BasicArrayListD.jnew_0()
            JR.send(this$hashtable, "jm_put_2", id, list)
            return(list)
        }
        return(mappingInputCanBeNullList)
}
JR.defineMethod(InputMapping.jclass, "jm_getMappedInput_1", InputMapping.jvm_getMappedInput_1)

InputMapping.jvm_getHashtable_0 <- function(this) {
        return(this$hashtable)
}
JR.defineMethod(InputMapping.jclass, "jm_getHashtable_0", InputMapping.jvm_getHashtable_0)



