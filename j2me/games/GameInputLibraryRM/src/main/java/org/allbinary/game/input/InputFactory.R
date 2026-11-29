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

InputFactory.jclass <- JR.newClass("InputFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, KEY_CODE_LABEL = NULL, DEVICE_ID_LABEL = NULL, MAX = 0, inputIntegerArray = NULL, NO_INPUT = NULL), FALSE)
InputFactory.jcell_instance <- NULL
InputFactory.jclinitDone <- FALSE
InputFactory.jclinit <- function() {
    if (!InputFactory.jclinitDone) {
        InputFactory.jclinitDone <<- TRUE
        InputFactory.jcell_instance <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
InputFactory.jstatic_instance <- function() { InputFactory.jclinit(); InputFactory.jcell_instance }
InputFactory.jsetstatic_instance <- function(jvalue) { InputFactory.jclinit(); InputFactory.jcell_instance <<- jvalue; invisible(jvalue) }

InputFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$KEY_CODE_LABEL <- "KeyCode: "
    this$DEVICE_ID_LABEL <- "DeviceId: "
    this$MAX <- JR.send(SmallIntegerSingletonFactory.jm_getInstance_0(), "jm_getMin_0")
    this$inputIntegerArray <- JR.newArray(NULL, this$MAX)
    this$NO_INPUT <- Input.jnew_2(0, JR.get(this$commonStrings, "UNKNOWN"))
    invisible(NULL)
}

InputFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    InputFactory.jfields(this)
        size <- JR.alength(this$inputIntegerArray)
        {
            index <- 0
            while (index < size) {
            JR.aset(this$inputIntegerArray, index, this$NO_INPUT)
                index <- JR.i32(index + 1)
            }
        }
    invisible(this)
}
InputFactory.jnew_0 <- function() { this <- JR.newObject(InputFactory.jclass); InputFactory.jinit_0(this); this }

InputFactory.jm_getInstance_0 <- function() {
        if (JR.same(InputFactory.jstatic_instance(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            InputFactory.jsetstatic_instance(InputFactory.jnew_0())
        }
        return(InputFactory.jstatic_instance())
}

InputFactory.jvm_add_2 <- function(this, id, input) {
        JR.aset(this$inputIntegerArray, id, input)
}
JR.defineMethod(InputFactory.jclass, "jm_add_2", InputFactory.jvm_add_2)

InputFactory.jvm_getInstanceById_1 <- function(this, id) {
        if (id < 0) {
            id <- JR.i32(-id)
        }
        if (id > JR.alength(this$inputIntegerArray)) {
            JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Warning id: "), "jm_appendint_1", id)), this, JR.get(this$commonStrings, "GET_INSTANCE"))
            return(this$NO_INPUT)
        }
        return(JR.aget(this$inputIntegerArray, id))
}
JR.defineMethod(InputFactory.jclass, "jm_getInstanceById_1", InputFactory.jvm_getInstanceById_1)



