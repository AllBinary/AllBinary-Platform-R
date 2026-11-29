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

UpgradeDowngradeTouchButtonsBuilder.jclass <- JR.newClass("UpgradeDowngradeTouchButtonsBuilder", function() BaseTouchInput.jclass, function() list(),
    list(logUtil = NULL), FALSE)
UpgradeDowngradeTouchButtonsBuilder.jclinitDone <- FALSE
UpgradeDowngradeTouchButtonsBuilder.jclinit <- function() {
    if (!UpgradeDowngradeTouchButtonsBuilder.jclinitDone) {
        UpgradeDowngradeTouchButtonsBuilder.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

UpgradeDowngradeTouchButtonsBuilder.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}
UpgradeDowngradeTouchButtonsBuilder.jinit_0 <- function(this) {
    BaseTouchInput.jinit_0(this)
    UpgradeDowngradeTouchButtonsBuilder.jfields(this)
    invisible(this)
}
UpgradeDowngradeTouchButtonsBuilder.jnew_0 <- function() { this <- JR.newObject(UpgradeDowngradeTouchButtonsBuilder.jclass); UpgradeDowngradeTouchButtonsBuilder.jinit_0(this); this }

UpgradeDowngradeTouchButtonsBuilder.jvm_getList_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
            list <- BasicArrayListD.jnew_0()
            touchButtonLocationHelper <- TouchButtonLocationHelper.jnew_0()
            cellPositionFactory <- CellPositionFactory.jm_getInstance_0()
            basicTouchButtonCellPositionFactory <- BasicTouchButtonCellPositionFactory.jnew_0()
            if (!JR.same(JR.get(basicTouchButtonCellPositionFactory, "SECOND_FROM_TOP_LEFT"), JR.get(cellPositionFactory, "NONE")) && !JR.same(JR.get(basicTouchButtonCellPositionFactory, "SECOND_FROM_TOP_RIGHT"), JR.get(cellPositionFactory, "NONE"))) {
                commonButtons <- CommonButtons.jm_getInstance_0()
                UP <- TouchButton.jm_createButton_6(JR.get(BasicTouchInputFactory.jm_getInstance_0(), "SPECIAL_BUTTON_TWO"), TouchButtonUpgradeResource.jm_getInstance_0(), JR.get(commonButtons, "NORMAL_BUTTON"), JR.get(basicTouchButtonCellPositionFactory, "SECOND_FROM_TOP_LEFT"), JR.send(touchButtonLocationHelper, "jm_getColumnsRemainderHalf_0"), JR.send(touchButtonLocationHelper, "jm_getRowsRemainderHalf_0"))
                DOWN <- TouchButton.jm_createButton_6(JR.get(BasicTouchInputFactory.jm_getInstance_0(), "SPECIAL_BUTTON_ONE"), TouchButtonDowngradeResource.jm_getInstance_0(), JR.get(commonButtons, "NORMAL_BUTTON"), JR.get(basicTouchButtonCellPositionFactory, "SECOND_FROM_TOP_RIGHT"), JR.send(touchButtonLocationHelper, "jm_getColumnsRemainderHalf_0"), JR.send(touchButtonLocationHelper, "jm_getRowsRemainderHalf_0"))
                JR.send(list, "jm_add_1", UP)
                JR.send(list, "jm_add_1", DOWN)
            }
            return(list)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "CONSTRUCTOR"), e)
            return(JR.send(BasicArrayListUtil.jm_getInstance_0(), "jm_getImmutableInstance_0"))
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(UpgradeDowngradeTouchButtonsBuilder.jclass, "jm_getList_0", UpgradeDowngradeTouchButtonsBuilder.jvm_getList_0)



