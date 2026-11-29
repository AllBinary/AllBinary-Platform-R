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
BasicTouchButtonsBuilder.jcell_SINGLETON <- NULL
BasicTouchButtonsBuilder.jclinitDone <- FALSE
BasicTouchButtonsBuilder.jclinit <- function() {
    if (!BasicTouchButtonsBuilder.jclinitDone) {
        BasicTouchButtonsBuilder.jclinitDone <<- TRUE
        BasicTouchButtonsBuilder.jcell_SINGLETON <<- BasicTouchButtonsBuilder.jnew_0()
    }
    invisible(NULL)
}
BasicTouchButtonsBuilder.jstatic_SINGLETON <- function() { BasicTouchButtonsBuilder.jclinit(); BasicTouchButtonsBuilder.jcell_SINGLETON }
BasicTouchButtonsBuilder.jsetstatic_SINGLETON <- function(jvalue) { BasicTouchButtonsBuilder.jclinit(); BasicTouchButtonsBuilder.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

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

BasicTouchButtonsBuilder.jm_getInstance_0 <- function() {
        return(BasicTouchButtonsBuilder.jstatic_SINGLETON())
}

BasicTouchButtonsBuilder.jvm_getList_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "GET_LIST"))
            list <- BasicArrayListD.jnew_0()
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



