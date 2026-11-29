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

PreGameScrollSelectionTouchButtonsBuilder.jclass <- JR.newClass("PreGameScrollSelectionTouchButtonsBuilder", function() BaseTouchInput.jclass, function() list(),
    list(logUtil = NULL), FALSE)
PreGameScrollSelectionTouchButtonsBuilder.jclinitDone <- FALSE
PreGameScrollSelectionTouchButtonsBuilder.jclinit <- function() {
    if (!PreGameScrollSelectionTouchButtonsBuilder.jclinitDone) {
        PreGameScrollSelectionTouchButtonsBuilder.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PreGameScrollSelectionTouchButtonsBuilder.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}
PreGameScrollSelectionTouchButtonsBuilder.jinit_0 <- function(this) {
    BaseTouchInput.jinit_0(this)
    PreGameScrollSelectionTouchButtonsBuilder.jfields(this)
    invisible(this)
}
PreGameScrollSelectionTouchButtonsBuilder.jnew_0 <- function() { this <- JR.newObject(PreGameScrollSelectionTouchButtonsBuilder.jclass); PreGameScrollSelectionTouchButtonsBuilder.jinit_0(this); this }

PreGameScrollSelectionTouchButtonsBuilder.jvm_getList_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "GET_LIST"))
            list <- BasicArrayListD.jnew_0()
            touchButtonLocationHelper <- TouchButtonLocationHelper.jnew_0()
            commonButtons <- CommonButtons.jm_getInstance_0()
            basicTouchButtonCellPositionFactory <- BasicTouchButtonCellPositionFactory.jnew_0()
            LEFT <- TouchButton.jm_createButton_6(JR.get(BasicTouchInputFactory.jm_getInstance_0(), "LEFT"), TouchButtonStrafeLeftResource.jm_getInstance_0(), JR.get(commonButtons, "NORMAL_BUTTON"), JR.get(basicTouchButtonCellPositionFactory, "TOP_LEFT"), JR.send(touchButtonLocationHelper, "jm_getColumnsRemainderHalf_0"), JR.send(touchButtonLocationHelper, "jm_getRowsRemainderHalf_0"))
            RIGHT <- TouchButton.jm_createButton_6(JR.get(BasicTouchInputFactory.jm_getInstance_0(), "RIGHT"), TouchButtonStrafeRightResource.jm_getInstance_0(), JR.get(commonButtons, "NORMAL_BUTTON"), JR.get(basicTouchButtonCellPositionFactory, "TOP_RIGHT"), JR.send(touchButtonLocationHelper, "jm_getColumnsRemainderHalf_0"), JR.send(touchButtonLocationHelper, "jm_getRowsRemainderHalf_0"))
            START <- TouchButton.jm_createButton_6(JR.get(BasicTouchInputFactory.jm_getInstance_0(), "SPECIAL_BUTTON_FIVE"), TouchButtonStartResource.jm_getInstance_0(), JR.get(commonButtons, "NORMAL_BUTTON"), JR.get(basicTouchButtonCellPositionFactory, "BOTTOM_RIGHT"), JR.send(touchButtonLocationHelper, "jm_getColumnsRemainderHalf_0"), JR.send(touchButtonLocationHelper, "jm_getRowsRemainderHalf_0"))
            JR.send(list, "jm_add_1", LEFT)
            JR.send(list, "jm_add_1", RIGHT)
            JR.send(list, "jm_add_1", START)
            return(list)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "GET_LIST"), e)
            return(JR.send(BasicArrayListUtil.jm_getInstance_0(), "jm_getImmutableInstance_0"))
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(PreGameScrollSelectionTouchButtonsBuilder.jclass, "jm_getList_0", PreGameScrollSelectionTouchButtonsBuilder.jvm_getList_0)



