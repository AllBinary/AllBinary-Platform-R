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

CanvasExpandUtil.jclass <- JR.newClass("CanvasExpandUtil", function() JObject.jclass, function() list(),
    list(logUtil = NULL, stringUtil = NULL), FALSE)
CanvasExpandUtil.jcell_instance <- NULL
CanvasExpandUtil.jclinitDone <- FALSE
CanvasExpandUtil.jclinit <- function() {
    if (!CanvasExpandUtil.jclinitDone) {
        CanvasExpandUtil.jclinitDone <<- TRUE
        CanvasExpandUtil.jcell_instance <<- CanvasExpandUtil.jnew_0()
    }
    invisible(NULL)
}
CanvasExpandUtil.jstatic_instance <- function() { CanvasExpandUtil.jclinit(); CanvasExpandUtil.jcell_instance }
CanvasExpandUtil.jsetstatic_instance <- function(jvalue) { CanvasExpandUtil.jclinit(); CanvasExpandUtil.jcell_instance <<- jvalue; invisible(jvalue) }

CanvasExpandUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$stringUtil <- StringUtil.jm_getInstance_0()
    invisible(NULL)
}
CanvasExpandUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CanvasExpandUtil.jfields(this)
    invisible(this)
}
CanvasExpandUtil.jnew_0 <- function() { this <- JR.newObject(CanvasExpandUtil.jclass); CanvasExpandUtil.jinit_0(this); this }

CanvasExpandUtil.jm_getInstance_0 <- function() {
        return(CanvasExpandUtil.jstatic_instance())
}

CanvasExpandUtil.jvm_process_4 <- function(this, imageProcessorInput, increaseX, increaseY, visitor) {
        imageUtil <- ImageUtil.jm_getInstance_0()
        bufferedImageArray <- JR.send(imageProcessorInput, "jm_getBufferedImageArray_0")
        subBufferedImageArray <- JR.newArray(NULL, JR.alength(bufferedImageArray))
        size <- JR.alength(bufferedImageArray)
        bufferedImage <- NULL
        {
            index <- 0
            while (index < size) {
            bufferedImage <- JR.aget(bufferedImageArray, index)
            JR.aset(subBufferedImageArray, index, JR.send(imageUtil, "jm_createBufferedImage_4", bufferedImage, JR.i32(JR.send(bufferedImage, "jm_getWidth_0") + increaseX), JR.i32(JR.send(bufferedImage, "jm_getHeight_0") + increaseY), FALSE))
            JR.send(visitor, "jm_visit_3", JR.aget(subBufferedImageArray, index), JR.get(this$stringUtil, "EMPTY_STRING"), index)
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(CanvasExpandUtil.jclass, "jm_process_4", CanvasExpandUtil.jvm_process_4)



