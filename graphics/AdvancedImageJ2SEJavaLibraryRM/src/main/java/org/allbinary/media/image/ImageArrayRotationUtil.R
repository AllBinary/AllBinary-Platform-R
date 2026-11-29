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

ImageArrayRotationUtil.jclass <- JR.newClass("ImageArrayRotationUtil", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, TOTAL_ANGLE = NULL), FALSE)
ImageArrayRotationUtil.jcell_instance <- NULL
ImageArrayRotationUtil.jclinitDone <- FALSE
ImageArrayRotationUtil.jclinit <- function() {
    if (!ImageArrayRotationUtil.jclinitDone) {
        ImageArrayRotationUtil.jclinitDone <<- TRUE
        ImageArrayRotationUtil.jcell_instance <<- ImageArrayRotationUtil.jnew_0()
    }
    invisible(NULL)
}
ImageArrayRotationUtil.jstatic_instance <- function() { ImageArrayRotationUtil.jclinit(); ImageArrayRotationUtil.jcell_instance }
ImageArrayRotationUtil.jsetstatic_instance <- function(jvalue) { ImageArrayRotationUtil.jclinit(); ImageArrayRotationUtil.jcell_instance <<- jvalue; invisible(jvalue) }

ImageArrayRotationUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$TOTAL_ANGLE <- "totalAngle: "
    invisible(NULL)
}
ImageArrayRotationUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ImageArrayRotationUtil.jfields(this)
    invisible(this)
}
ImageArrayRotationUtil.jnew_0 <- function() { this <- JR.newObject(ImageArrayRotationUtil.jclass); ImageArrayRotationUtil.jinit_0(this); this }

ImageArrayRotationUtil.jm_getInstance_0 <- function() {
        return(ImageArrayRotationUtil.jstatic_instance())
}

ImageArrayRotationUtil.jvm_process_3 <- function(this, imageProcessorInput, input, visitor) {
        totalAngle <- NULL
        if (JR.same(input, JR.get(this$commonStrings, "UP"))) {
            totalAngle <- Integer.jm_valueOf_1(JR.i32(-90))
        } else if (JR.same(input, JR.get(this$commonStrings, "DOWN"))) {
            totalAngle <- Integer.jm_valueOf_1(90)
        } else {
            totalAngle <- Integer.jm_valueOf_1(input)
        }
        generatedBufferedImage <- NULL
        bufferedImageArray <- JR.send(imageProcessorInput, "jm_getBufferedImageArray_0")
        {
            index <- 0
            while (index < JR.alength(bufferedImageArray)) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(this$TOTAL_ANGLE), JR.str(totalAngle)), this, JR.get(this$commonStrings, "RUN"))
            generatedBufferedImage <- JR.send(ImageJ2SERotationUtil.jm_getInstance_0(), "jm_getRotatedImage_2", JR.aget(bufferedImageArray, index), JR.send(totalAngle, "jm_intValue_0"))
            JR.send(visitor, "jm_visit_3", generatedBufferedImage, input, index)
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(ImageArrayRotationUtil.jclass, "jm_process_3", ImageArrayRotationUtil.jvm_process_3)



