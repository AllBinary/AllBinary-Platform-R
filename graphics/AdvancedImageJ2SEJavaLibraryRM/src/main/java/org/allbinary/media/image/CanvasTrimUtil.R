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
# package org.allbinary.media.image

CanvasTrimUtil.jclass <- JR.newClass("CanvasTrimUtil", function() JObject.jclass, function() list(),
    list(logUtil = NULL, stringUtil = NULL), FALSE)
CanvasTrimUtil.jcell_instance <- NULL
CanvasTrimUtil.jclinitDone <- FALSE
CanvasTrimUtil.jclinit <- function() {
    if (!CanvasTrimUtil.jclinitDone) {
        CanvasTrimUtil.jclinitDone <<- TRUE
        CanvasTrimUtil.jcell_instance <<- CanvasTrimUtil.jnew_0()
    }
    invisible(NULL)
}
CanvasTrimUtil.jstatic_instance <- function() { CanvasTrimUtil.jclinit(); CanvasTrimUtil.jcell_instance }
CanvasTrimUtil.jsetstatic_instance <- function(jvalue) { CanvasTrimUtil.jclinit(); CanvasTrimUtil.jcell_instance <<- jvalue; invisible(jvalue) }

CanvasTrimUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$stringUtil <- StringUtil.jm_getInstance_0()
    invisible(NULL)
}
CanvasTrimUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CanvasTrimUtil.jfields(this)
    invisible(this)
}
CanvasTrimUtil.jnew_0 <- function() { this <- JR.newObject(CanvasTrimUtil.jclass); CanvasTrimUtil.jinit_0(this); this }

CanvasTrimUtil.jm_getInstance_0 <- function() {
        return(CanvasTrimUtil.jstatic_instance())
}

CanvasTrimUtil.jvm_process_6 <- function(this, imageProcessorInput, cutCanvasFromLeftReduction, cutCanvasFromTopReduction, cutCanvasFromRightReduction, cutCanvasFromBottomReduction, visitor) {
        bufferedImageArray <- JR.send(imageProcessorInput, "jm_getBufferedImageArray_0")
        subBufferedImageArray <- JR.newArray(NULL, JR.alength(bufferedImageArray))
        size <- JR.alength(bufferedImageArray)
        bufferedImage <- NULL
        {
            index <- 0
            while (index < size) {
            bufferedImage <- JR.aget(bufferedImageArray, index)
            JR.aset(subBufferedImageArray, index, JR.send(bufferedImage, "jm_getSubimage_4", cutCanvasFromLeftReduction, cutCanvasFromTopReduction, JR.i32(JR.i32(JR.send(bufferedImage, "jm_getWidth_0") - cutCanvasFromLeftReduction) - cutCanvasFromRightReduction), JR.i32(JR.i32(JR.send(bufferedImage, "jm_getHeight_0") - cutCanvasFromTopReduction) - cutCanvasFromBottomReduction)))
            JR.send(visitor, "jm_visit_3", JR.aget(subBufferedImageArray, index), JR.get(this$stringUtil, "EMPTY_STRING"), index)
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(CanvasTrimUtil.jclass, "jm_process_6", CanvasTrimUtil.jvm_process_6)



