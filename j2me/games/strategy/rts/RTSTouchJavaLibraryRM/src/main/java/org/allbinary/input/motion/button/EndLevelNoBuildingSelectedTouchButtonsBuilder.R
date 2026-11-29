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

EndLevelNoBuildingSelectedTouchButtonsBuilder.jclass <- JR.newClass("EndLevelNoBuildingSelectedTouchButtonsBuilder", function() TouchButtonsListBuilder.jclass, function() list(),
    list(logUtil = NULL), FALSE)
EndLevelNoBuildingSelectedTouchButtonsBuilder.jclinitDone <- FALSE
EndLevelNoBuildingSelectedTouchButtonsBuilder.jclinit <- function() {
    if (!EndLevelNoBuildingSelectedTouchButtonsBuilder.jclinitDone) {
        EndLevelNoBuildingSelectedTouchButtonsBuilder.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

EndLevelNoBuildingSelectedTouchButtonsBuilder.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}
EndLevelNoBuildingSelectedTouchButtonsBuilder.jinit_0 <- function(this) {
    TouchButtonsListBuilder.jinit_0(this)
    EndLevelNoBuildingSelectedTouchButtonsBuilder.jfields(this)
    invisible(this)
}
EndLevelNoBuildingSelectedTouchButtonsBuilder.jnew_0 <- function() { this <- JR.newObject(EndLevelNoBuildingSelectedTouchButtonsBuilder.jclass); EndLevelNoBuildingSelectedTouchButtonsBuilder.jinit_0(this); this }

EndLevelNoBuildingSelectedTouchButtonsBuilder.jvm_getList_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
            list <- BasicArrayListD.jnew_0()
            JR.send(list, "jm_addAllList_1", JR.send(BasicTouchButtonsBuilder.jnew_0(), "jm_getList_0"))
            JR.send(list, "jm_addAllList_1", JR.send(BuildingScrollTouchButtonsBuilder.jnew_0(), "jm_getList_0"))
            JR.send(this, "jm_addList_1", list)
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
JR.defineMethod(EndLevelNoBuildingSelectedTouchButtonsBuilder.jclass, "jm_getList_0", EndLevelNoBuildingSelectedTouchButtonsBuilder.jvm_getList_0)



