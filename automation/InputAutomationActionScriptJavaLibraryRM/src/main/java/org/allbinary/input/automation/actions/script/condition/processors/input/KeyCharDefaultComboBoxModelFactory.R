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
# package org.allbinary.input.automation.actions.script.condition.processors.input

KeyCharDefaultComboBoxModelFactory.jclass <- JR.newClass("KeyCharDefaultComboBoxModelFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
KeyCharDefaultComboBoxModelFactory.jclinitDone <- FALSE
KeyCharDefaultComboBoxModelFactory.jclinit <- function() {
    if (!KeyCharDefaultComboBoxModelFactory.jclinitDone) {
        KeyCharDefaultComboBoxModelFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

KeyCharDefaultComboBoxModelFactory.jfields <- function(this) {
    invisible(NULL)
}

KeyCharDefaultComboBoxModelFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    KeyCharDefaultComboBoxModelFactory.jfields(this)
    invisible(this)
}
KeyCharDefaultComboBoxModelFactory.jnew_0 <- function() { this <- JR.newObject(KeyCharDefaultComboBoxModelFactory.jclass); KeyCharDefaultComboBoxModelFactory.jinit_0(this); this }

KeyCharDefaultComboBoxModelFactory.jm_getInstance_0 <- function() {
        defaultComboBoxModel <- DefaultComboBoxModel.jnew_0()
        keyArray <- KeySingletonFactory.jm_getArray_0()
        {
            index <- 0
            while (index < JR.alength(keyArray)) {
            nextKey <- JR.aget(keyArray, index)
            keyStroke <- KeyStroke.jm_getKeyStroke_2(JR.send(nextKey, "jm_intValue_0"), 0)
            keyChar <- KeyStrokeMap.jm_getChar_1(keyStroke)
            JR.send(defaultComboBoxModel, "jm_addElement_1", JR.charString(keyChar))
                index <- JR.i32(index + 1)
            }
        }
        return(defaultComboBoxModel)
}



