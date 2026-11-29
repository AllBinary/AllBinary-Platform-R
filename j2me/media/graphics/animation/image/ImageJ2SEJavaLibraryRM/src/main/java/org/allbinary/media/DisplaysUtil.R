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
# package org.allbinary.media

DisplaysUtil.jclass <- JR.newClass("DisplaysUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
DisplaysUtil.jcell_instance <- NULL
DisplaysUtil.jclinitDone <- FALSE
DisplaysUtil.jclinit <- function() {
    if (!DisplaysUtil.jclinitDone) {
        DisplaysUtil.jclinitDone <<- TRUE
        DisplaysUtil.jcell_instance <<- DisplaysUtil.jnew_0()
    }
    invisible(NULL)
}
DisplaysUtil.jstatic_instance <- function() { DisplaysUtil.jclinit(); DisplaysUtil.jcell_instance }
DisplaysUtil.jsetstatic_instance <- function(jvalue) { DisplaysUtil.jclinit(); DisplaysUtil.jcell_instance <<- jvalue; invisible(jvalue) }

DisplaysUtil.jfields <- function(this) {
    invisible(NULL)
}
DisplaysUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    DisplaysUtil.jfields(this)
    invisible(this)
}
DisplaysUtil.jnew_0 <- function() { this <- JR.newObject(DisplaysUtil.jclass); DisplaysUtil.jinit_0(this); this }

DisplaysUtil.jm_getInstance_0 <- function() {
        return(DisplaysUtil.jstatic_instance())
}

DisplaysUtil.jvm_getPrimaryScreenSize_0 <- function(this) {
        dimension <- JR.send(Toolkit.jm_getDefaultToolkit_0(), "jm_getScreenSize_0")
        return(Rectangle.jnew_3(JR.get(PointFactory.jm_getInstance_0(), "ZERO_ZERO"), JR.get(dimension, "width"), JR.get(dimension, "height")))
}
JR.defineMethod(DisplaysUtil.jclass, "jm_getPrimaryScreenSize_0", DisplaysUtil.jvm_getPrimaryScreenSize_0)

DisplaysUtil.jvm_getScreenSizesAsRectangleArray_0 <- function(this) {
        graphicsEnvironment <- GraphicsEnvironment.jm_getLocalGraphicsEnvironment_0()
        graphicsDeviceArray <- JR.send(graphicsEnvironment, "jm_getScreenDevices_0")
        graphicsDevice <- NULL
        displayMode <- NULL
        rectangle <- NULL
        size <- JR.alength(graphicsDeviceArray)
        rectangleArray <- JR.newArray(NULL, size)
        {
            index <- 0
            while (index < size) {
            graphicsDevice <- JR.aget(graphicsDeviceArray, index)
            displayMode <- JR.send(graphicsDevice, "jm_getDisplayMode_0")
            rectangle <- Rectangle.jnew_3(JR.get(PointFactory.jm_getInstance_0(), "ZERO_ZERO"), JR.send(displayMode, "jm_getWidth_0"), JR.send(displayMode, "jm_getHeight_0"))
            JR.aset(rectangleArray, index, rectangle)
                index <- JR.i32(index + 1)
            }
        }
        return(rectangleArray)
}
JR.defineMethod(DisplaysUtil.jclass, "jm_getScreenSizesAsRectangleArray_0", DisplaysUtil.jvm_getScreenSizesAsRectangleArray_0)



