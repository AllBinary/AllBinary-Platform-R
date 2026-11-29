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
# package org.allbinary.input.motion.button

BasicTouchButtonsBuilder.jclass <- JR.newClass("BasicTouchButtonsBuilder", function() BaseTouchInput.jclass, function() list(),
    list(logUtil = NULL), FALSE)
BasicTouchButtonsBuilder.jclinitDone <- FALSE
BasicTouchButtonsBuilder.jclinit <- function() {
    if (!BasicTouchButtonsBuilder.jclinitDone) {
        BasicTouchButtonsBuilder.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicTouchButtonsBuilder.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}
BasicTouchButtonsBuilder.jinit_0 <- function(this) {
    BaseTouchInput.jinit_0(this)
    BasicTouchButtonsBuilder.jfields(this)
    invisible(this)
}
BasicTouchButtonsBuilder.jnew_0 <- function() { this <- JR.newObject(BasicTouchButtonsBuilder.jclass); BasicTouchButtonsBuilder.jinit_0(this); this }

BasicTouchButtonsBuilder.jvm_getList_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
            list <- BasicArrayListD.jnew_0()
            commonButtons <- CommonButtons.jm_getInstance_0()
            touchButtonLocationHelper <- TouchButtonLocationHelper.jnew_0()
            basicTouchButtonCellPositionFactory <- BasicTouchButtonCellPositionFactory.jnew_0()
            UP <- TouchButton.jm_createButton_6(JR.get(BasicTouchInputFactory.jm_getInstance_0(), "UP"), TouchButtonUpResource.jm_getInstance_0(), JR.get(commonButtons, "NORMAL_BUTTON"), JR.get(basicTouchButtonCellPositionFactory, "SECOND_FROM_BOTTOM_LEFT"), JR.send(touchButtonLocationHelper, "jm_getColumnsRemainderHalf_0"), JR.send(touchButtonLocationHelper, "jm_getRowsRemainderHalf_0"))
            DOWN <- TouchButton.jm_createButton_6(JR.get(BasicTouchInputFactory.jm_getInstance_0(), "DOWN"), TouchButtonDownResource.jm_getInstance_0(), JR.get(commonButtons, "NORMAL_BUTTON"), JR.get(basicTouchButtonCellPositionFactory, "BOTTOM_LEFT"), JR.send(touchButtonLocationHelper, "jm_getColumnsRemainderHalf_0"), JR.send(touchButtonLocationHelper, "jm_getRowsRemainderHalf_0"))
            LEFT <- TouchButton.jm_createButton_6(JR.get(BasicTouchInputFactory.jm_getInstance_0(), "SPECIAL_BUTTON_FOUR"), TouchButtonTurnLeftResource.jm_getInstance_0(), JR.get(commonButtons, "NORMAL_BUTTON"), JR.get(basicTouchButtonCellPositionFactory, "BOTTOM_SECOND_FROM_RIGHT"), JR.send(touchButtonLocationHelper, "jm_getColumnsRemainderHalf_0"), JR.send(touchButtonLocationHelper, "jm_getRowsRemainderHalf_0"))
            RIGHT <- TouchButton.jm_createButton_6(JR.get(BasicTouchInputFactory.jm_getInstance_0(), "SPECIAL_BUTTON_THREE"), TouchButtonTurnRightResource.jm_getInstance_0(), JR.get(commonButtons, "NORMAL_BUTTON"), JR.get(basicTouchButtonCellPositionFactory, "BOTTOM_RIGHT"), JR.send(touchButtonLocationHelper, "jm_getColumnsRemainderHalf_0"), JR.send(touchButtonLocationHelper, "jm_getRowsRemainderHalf_0"))
            JR.send(list, "jm_add_1", UP)
            JR.send(list, "jm_add_1", LEFT)
            JR.send(list, "jm_add_1", RIGHT)
            JR.send(list, "jm_add_1", DOWN)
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
JR.defineMethod(BasicTouchButtonsBuilder.jclass, "jm_getList_0", BasicTouchButtonsBuilder.jvm_getList_0)



