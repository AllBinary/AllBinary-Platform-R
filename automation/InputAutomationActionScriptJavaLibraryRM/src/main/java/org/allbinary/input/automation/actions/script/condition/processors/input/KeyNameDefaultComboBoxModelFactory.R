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

KeyNameDefaultComboBoxModelFactory.jclass <- JR.newClass("KeyNameDefaultComboBoxModelFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
KeyNameDefaultComboBoxModelFactory.jclinitDone <- FALSE
KeyNameDefaultComboBoxModelFactory.jclinit <- function() {
    if (!KeyNameDefaultComboBoxModelFactory.jclinitDone) {
        KeyNameDefaultComboBoxModelFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

KeyNameDefaultComboBoxModelFactory.jfields <- function(this) {
    invisible(NULL)
}

KeyNameDefaultComboBoxModelFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    KeyNameDefaultComboBoxModelFactory.jfields(this)
    invisible(this)
}
KeyNameDefaultComboBoxModelFactory.jnew_0 <- function() { this <- JR.newObject(KeyNameDefaultComboBoxModelFactory.jclass); KeyNameDefaultComboBoxModelFactory.jinit_0(this); this }

KeyNameDefaultComboBoxModelFactory.jm_getInstance_0 <- function() {
        defaultComboBoxModel <- DefaultComboBoxModel.jnew_0()
        keyArray <- KeySingletonFactory.jm_getArray_0()
        {
            index <- 0
            while (index < JR.alength(keyArray)) {
            keyAsString <- KeyEvent.jm_getKeyText_1(JR.aget(keyArray, index))
            JR.send(defaultComboBoxModel, "jm_addElement_1", keyAsString)
                index <- JR.i32(index + 1)
            }
        }
        return(defaultComboBoxModel)
}



