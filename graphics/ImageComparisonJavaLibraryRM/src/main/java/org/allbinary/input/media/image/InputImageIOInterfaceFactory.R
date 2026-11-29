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
# package org.allbinary.input.media.image

InputImageIOInterfaceFactory.jclass <- JR.newClass("InputImageIOInterfaceFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
InputImageIOInterfaceFactory.jclinitDone <- FALSE
InputImageIOInterfaceFactory.jclinit <- function() {
    if (!InputImageIOInterfaceFactory.jclinitDone) {
        InputImageIOInterfaceFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

InputImageIOInterfaceFactory.jfields <- function(this) {
    invisible(NULL)
}

InputImageIOInterfaceFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    InputImageIOInterfaceFactory.jfields(this)
    invisible(this)
}
InputImageIOInterfaceFactory.jnew_0 <- function() { this <- JR.newObject(InputImageIOInterfaceFactory.jclass); InputImageIOInterfaceFactory.jinit_0(this); this }

InputImageIOInterfaceFactory.jm_getInstance_1 <- function(imageType) {
        if (JR.same(imageType, InputImageType.jstatic_CAPTURE())) {
            return(CapturedImageInputOutput.jnew_0())
        } else if (JR.same(imageType, InputImageType.jstatic_COMPARISON())) {
            return(ComparisonImageInputOutput.jnew_0())
        } else if (JR.same(imageType, InputImageType.jstatic_MOTION())) {
            return(MotionRectanglesImageInputOutput.jnew_0())
        } else {
            JR.throw(Exception.jnew_1(JR.concat("No ImageIOInterface for: ", JR.str(JR.toString(imageType)))))
        }
}



