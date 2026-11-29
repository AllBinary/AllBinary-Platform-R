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
# package org.allbinary.animation.caption

CaptionAnimationHelperBase.jclass <- JR.newClass("CaptionAnimationHelperBase", function() Animation.jclass, function() list(),
    list(), FALSE)
CaptionAnimationHelperBase.jcell_INSTANCE <- NULL
CaptionAnimationHelperBase.jclinitDone <- FALSE
CaptionAnimationHelperBase.jclinit <- function() {
    if (!CaptionAnimationHelperBase.jclinitDone) {
        CaptionAnimationHelperBase.jclinitDone <<- TRUE
        CaptionAnimationHelperBase.jcell_INSTANCE <<- CaptionAnimationHelperBase.jnew_0()
    }
    invisible(NULL)
}
CaptionAnimationHelperBase.jstatic_INSTANCE <- function() { CaptionAnimationHelperBase.jclinit(); CaptionAnimationHelperBase.jcell_INSTANCE }
CaptionAnimationHelperBase.jsetstatic_INSTANCE <- function(jvalue) { CaptionAnimationHelperBase.jclinit(); CaptionAnimationHelperBase.jcell_INSTANCE <<- jvalue; invisible(jvalue) }

CaptionAnimationHelperBase.jfields <- function(this) {
    invisible(NULL)
}
CaptionAnimationHelperBase.jinit_0 <- function(this) {
    Animation.jinit_0(this)
    CaptionAnimationHelperBase.jfields(this)
    invisible(this)
}
CaptionAnimationHelperBase.jnew_0 <- function() { this <- JR.newObject(CaptionAnimationHelperBase.jclass); CaptionAnimationHelperBase.jinit_0(this); this }

CaptionAnimationHelperBase.jvm_isShowing_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(CaptionAnimationHelperBase.jclass, "jm_isShowing_0", CaptionAnimationHelperBase.jvm_isShowing_0)

CaptionAnimationHelperBase.jvm_tick_0 <- function(this) {
}
JR.defineMethod(CaptionAnimationHelperBase.jclass, "jm_tick_0", CaptionAnimationHelperBase.jvm_tick_0)

CaptionAnimationHelperBase.jvm_update_2 <- function(this, message, basicColor) {
}
JR.defineMethod(CaptionAnimationHelperBase.jclass, "jm_update_2", CaptionAnimationHelperBase.jvm_update_2)

CaptionAnimationHelperBase.jvm_paintXY_3 <- function(this, graphics, x, y) {
}
JR.defineMethod(CaptionAnimationHelperBase.jclass, "jm_paintXY_3", CaptionAnimationHelperBase.jvm_paintXY_3)



