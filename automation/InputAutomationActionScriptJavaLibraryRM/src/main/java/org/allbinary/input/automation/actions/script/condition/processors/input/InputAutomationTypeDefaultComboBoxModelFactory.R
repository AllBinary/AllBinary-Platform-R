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

InputAutomationTypeDefaultComboBoxModelFactory.jclass <- JR.newClass("InputAutomationTypeDefaultComboBoxModelFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
InputAutomationTypeDefaultComboBoxModelFactory.jclinitDone <- FALSE
InputAutomationTypeDefaultComboBoxModelFactory.jclinit <- function() {
    if (!InputAutomationTypeDefaultComboBoxModelFactory.jclinitDone) {
        InputAutomationTypeDefaultComboBoxModelFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

InputAutomationTypeDefaultComboBoxModelFactory.jfields <- function(this) {
    invisible(NULL)
}

InputAutomationTypeDefaultComboBoxModelFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    InputAutomationTypeDefaultComboBoxModelFactory.jfields(this)
    invisible(this)
}
InputAutomationTypeDefaultComboBoxModelFactory.jnew_0 <- function() { this <- JR.newObject(InputAutomationTypeDefaultComboBoxModelFactory.jclass); InputAutomationTypeDefaultComboBoxModelFactory.jinit_0(this); this }

InputAutomationTypeDefaultComboBoxModelFactory.jm_getInstance_0 <- function() {
        defaultComboBoxModel <- DefaultComboBoxModel.jnew_0()
        set <- JR.send(JR.send(InputRobotFactory.jm_getInstance_0(), "jm_get_0"), "jm_keySet_0")
        nameArray <- JR.send(set, "jm_toArray_0")
        size <- JR.alength(nameArray)
        {
            index <- 0
            while (index < size) {
            JR.send(defaultComboBoxModel, "jm_addElement_1", JR.aget(nameArray, index))
                index <- JR.i32(index + 1)
            }
        }
        return(defaultComboBoxModel)
}



