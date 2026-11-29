# 
# AllBinary Open License Version 1 
# Copyright (c) 2007 AllBinary 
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
# package org.allbinary.input.motion.button

TouchButtonsListBuilder.jclass <- JR.newClass("TouchButtonsListBuilder", function() BaseTouchInput.jclass, function() list(),
    list(baseTouchInputList = NULL), FALSE)
TouchButtonsListBuilder.jclinitDone <- FALSE
TouchButtonsListBuilder.jclinit <- function() {
    if (!TouchButtonsListBuilder.jclinitDone) {
        TouchButtonsListBuilder.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TouchButtonsListBuilder.jfields <- function(this) {
    this$baseTouchInputList <- BasicArrayListD.jnew_0()
    invisible(NULL)
}
TouchButtonsListBuilder.jinit_0 <- function(this) {
    BaseTouchInput.jinit_0(this)
    TouchButtonsListBuilder.jfields(this)
    invisible(this)
}
TouchButtonsListBuilder.jnew_0 <- function() { this <- JR.newObject(TouchButtonsListBuilder.jclass); TouchButtonsListBuilder.jinit_0(this); this }

TouchButtonsListBuilder.jvm_addList_1 <- function(this, list) {
        size <- JR.send(this$baseTouchInputList, "jm_size_0")
        baseTouchInput <- NULL
        {
            index <- 0
            while (index < size) {
            baseTouchInput <- JR.send(this$baseTouchInputList, "jm_get_1", index)
            JR.send(list, "jm_addAllList_1", JR.send(baseTouchInput, "jm_getList_0"))
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(TouchButtonsListBuilder.jclass, "jm_addList_1", TouchButtonsListBuilder.jvm_addList_1)

TouchButtonsListBuilder.jvm_add_1 <- function(this, baseTouchInput) {
        JR.send(this$baseTouchInputList, "jm_add_1", baseTouchInput)
}
JR.defineMethod(TouchButtonsListBuilder.jclass, "jm_add_1", TouchButtonsListBuilder.jvm_add_1)



