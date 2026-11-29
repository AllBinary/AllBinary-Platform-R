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

BasicNeededTouchButtonsBuilder.jclass <- JR.newClass("BasicNeededTouchButtonsBuilder", function() BaseTouchInput.jclass, function() list(),
    list(logUtil = NULL), FALSE)
BasicNeededTouchButtonsBuilder.jclinitDone <- FALSE
BasicNeededTouchButtonsBuilder.jclinit <- function() {
    if (!BasicNeededTouchButtonsBuilder.jclinitDone) {
        BasicNeededTouchButtonsBuilder.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicNeededTouchButtonsBuilder.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}
BasicNeededTouchButtonsBuilder.jinit_0 <- function(this) {
    BaseTouchInput.jinit_0(this)
    BasicNeededTouchButtonsBuilder.jfields(this)
    invisible(this)
}
BasicNeededTouchButtonsBuilder.jnew_0 <- function() { this <- JR.newObject(BasicNeededTouchButtonsBuilder.jclass); BasicNeededTouchButtonsBuilder.jinit_0(this); this }

BasicNeededTouchButtonsBuilder.jvm_getList_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
            list <- BasicArrayListD.jnew_0()
            touchButtonLocationHelper <- TouchButtonLocationHelper.jnew_0()
            basicTouchButtonCellPositionFactory <- BasicTouchButtonCellPositionFactory.jnew_0()
            commonButtons <- CommonButtons.jm_getInstance_0()
            animationInterface <- JR.send(NullAnimationFactory.jm_getFactoryInstance_0(), "jm_getInstance_1", 0)
            UP <- TouchButton.jnew_7(JR.get(BasicTouchInputFactory.jm_getInstance_0(), "UP"), animationInterface, animationInterface, JR.get(commonButtons, "NORMAL_BUTTON"), JR.get(basicTouchButtonCellPositionFactory, "SECOND_FROM_BOTTOM_LEFT"), JR.send(touchButtonLocationHelper, "jm_getColumnsRemainderHalf_0"), JR.send(touchButtonLocationHelper, "jm_getRowsRemainderHalf_0"))
            DOWN <- TouchButton.jnew_7(JR.get(BasicTouchInputFactory.jm_getInstance_0(), "DOWN"), animationInterface, animationInterface, JR.get(commonButtons, "NORMAL_BUTTON"), JR.get(basicTouchButtonCellPositionFactory, "BOTTOM_LEFT"), JR.send(touchButtonLocationHelper, "jm_getColumnsRemainderHalf_0"), JR.send(touchButtonLocationHelper, "jm_getRowsRemainderHalf_0"))
            LEFT <- TouchButton.jnew_7(JR.get(BasicTouchInputFactory.jm_getInstance_0(), "LEFT"), animationInterface, animationInterface, JR.get(commonButtons, "NORMAL_BUTTON"), JR.get(basicTouchButtonCellPositionFactory, "BOTTOM_SECOND_FROM_RIGHT"), JR.send(touchButtonLocationHelper, "jm_getColumnsRemainderHalf_0"), JR.send(touchButtonLocationHelper, "jm_getRowsRemainderHalf_0"))
            RIGHT <- TouchButton.jnew_7(JR.get(BasicTouchInputFactory.jm_getInstance_0(), "RIGHT"), animationInterface, animationInterface, JR.get(commonButtons, "NORMAL_BUTTON"), JR.get(basicTouchButtonCellPositionFactory, "BOTTOM_RIGHT"), JR.send(touchButtonLocationHelper, "jm_getColumnsRemainderHalf_0"), JR.send(touchButtonLocationHelper, "jm_getRowsRemainderHalf_0"))
            JR.send(list, "jm_add_1", UP)
            JR.send(list, "jm_add_1", DOWN)
            JR.send(list, "jm_add_1", LEFT)
            JR.send(list, "jm_add_1", RIGHT)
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
JR.defineMethod(BasicNeededTouchButtonsBuilder.jclass, "jm_getList_0", BasicNeededTouchButtonsBuilder.jvm_getList_0)



