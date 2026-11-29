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

CommonButtons.jclass <- JR.newClass("CommonButtons", function() JObject.jclass, function() list(),
    list(STANDARD_BUTTON_SIZE = 0, NORMAL_BUTTON = NULL, LARGE_BUTTON = NULL), FALSE)
CommonButtons.jcell_instance <- NULL
CommonButtons.jclinitDone <- FALSE
CommonButtons.jclinit <- function() {
    if (!CommonButtons.jclinitDone) {
        CommonButtons.jclinitDone <<- TRUE
        CommonButtons.jcell_instance <<- CommonButtons.jnew_0()
    }
    invisible(NULL)
}
CommonButtons.jstatic_instance <- function() { CommonButtons.jclinit(); CommonButtons.jcell_instance }
CommonButtons.jsetstatic_instance <- function(jvalue) { CommonButtons.jclinit(); CommonButtons.jcell_instance <<- jvalue; invisible(jvalue) }

CommonButtons.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

CommonButtons.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CommonButtons.jfields(this)
        displayInfo <- DisplayInfoSingleton.jm_getInstance_0()
        commonButtonSize <- 128
        while (commonButtonSize > 64) {
            totalColumns <- JR.idiv(JR.send(displayInfo, "jm_getLastWidth_0"), commonButtonSize)
            totalRows <- JR.idiv(JR.send(displayInfo, "jm_getLastHeight_0"), commonButtonSize)
            max <- totalColumns
            if (totalRows > max) {
                max <- totalRows
            }
            if (max > 9) {
                break
            }
            commonButtonSize <- JR.shr(commonButtonSize, 1)
        }
        this$STANDARD_BUTTON_SIZE <- commonButtonSize
        this$NORMAL_BUTTON <- Rectangle.jnew_3(JR.get(PointFactory.jm_getInstance_0(), "ZERO_ZERO"), this$STANDARD_BUTTON_SIZE, this$STANDARD_BUTTON_SIZE)
        this$LARGE_BUTTON <- Rectangle.jnew_3(JR.get(PointFactory.jm_getInstance_0(), "ZERO_ZERO"), JR.shl(this$STANDARD_BUTTON_SIZE, 1), JR.shl(this$STANDARD_BUTTON_SIZE, 1))
    invisible(this)
}
CommonButtons.jnew_0 <- function() { this <- JR.newObject(CommonButtons.jclass); CommonButtons.jinit_0(this); this }

CommonButtons.jm_getInstance_0 <- function() {
        return(CommonButtons.jstatic_instance())
}



