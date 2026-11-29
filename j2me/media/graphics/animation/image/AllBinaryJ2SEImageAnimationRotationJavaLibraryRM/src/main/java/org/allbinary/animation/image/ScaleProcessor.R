# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.animation.image

ScaleProcessor.jclass <- JR.newClass("ScaleProcessor", function() ScaleBaseProcessor.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, imageScaleUtil = NULL), FALSE)
ScaleProcessor.jcell_instanceC <- NULL
ScaleProcessor.jclinitDone <- FALSE
ScaleProcessor.jclinit <- function() {
    if (!ScaleProcessor.jclinitDone) {
        ScaleProcessor.jclinitDone <<- TRUE
        ScaleProcessor.jcell_instanceC <<- ScaleProcessor.jnew_0()
    }
    invisible(NULL)
}
ScaleProcessor.jstatic_instanceC <- function() { ScaleProcessor.jclinit(); ScaleProcessor.jcell_instanceC }
ScaleProcessor.jsetstatic_instanceC <- function(jvalue) { ScaleProcessor.jclinit(); ScaleProcessor.jcell_instanceC <<- jvalue; invisible(jvalue) }

ScaleProcessor.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$imageScaleUtil <- ImageScaleUtil.jm_getInstance_0()
    invisible(NULL)
}
ScaleProcessor.jinit_0 <- function(this) {
    ScaleBaseProcessor.jinit_0(this)
    ScaleProcessor.jfields(this)
    invisible(this)
}
ScaleProcessor.jnew_0 <- function() { this <- JR.newObject(ScaleProcessor.jclass); ScaleProcessor.jinit_0(this); this }

ScaleProcessor.jm_getInstance_0 <- function() {
        return(ScaleProcessor.jstatic_instanceC())
}

ScaleProcessor.jvm_update_8 <- function(this, originalImage, originalImageArray, ximageToShowArray, unused, scaleX, scaleY, maxScaleX, maxScaleY) {
        jcaught1 <- tryCatch({
            JR.send(this$imageScaleUtil, "jm_scale2_8", originalImage, originalImageArray, ximageToShowArray, unused, scaleX, scaleY, maxScaleX, maxScaleY)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "UPDATE"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ScaleProcessor.jclass, "jm_update_8", ScaleProcessor.jvm_update_8)



