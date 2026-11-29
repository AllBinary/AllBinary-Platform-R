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

TouchButtonsBuilderFactory.jclass <- JR.newClass("TouchButtonsBuilderFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
TouchButtonsBuilderFactory.jcell_NO_TOUCH_BUTTON_BUILDER_FACTORY <- NULL
TouchButtonsBuilderFactory.jclinitDone <- FALSE
TouchButtonsBuilderFactory.jclinit <- function() {
    if (!TouchButtonsBuilderFactory.jclinitDone) {
        TouchButtonsBuilderFactory.jclinitDone <<- TRUE
        TouchButtonsBuilderFactory.jcell_NO_TOUCH_BUTTON_BUILDER_FACTORY <<- TouchButtonsBuilderFactory.jnew_0()
    }
    invisible(NULL)
}
TouchButtonsBuilderFactory.jstatic_NO_TOUCH_BUTTON_BUILDER_FACTORY <- function() { TouchButtonsBuilderFactory.jclinit(); TouchButtonsBuilderFactory.jcell_NO_TOUCH_BUTTON_BUILDER_FACTORY }
TouchButtonsBuilderFactory.jsetstatic_NO_TOUCH_BUTTON_BUILDER_FACTORY <- function(jvalue) { TouchButtonsBuilderFactory.jclinit(); TouchButtonsBuilderFactory.jcell_NO_TOUCH_BUTTON_BUILDER_FACTORY <<- jvalue; invisible(jvalue) }

TouchButtonsBuilderFactory.jfields <- function(this) {
    invisible(NULL)
}
TouchButtonsBuilderFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TouchButtonsBuilderFactory.jfields(this)
    invisible(this)
}
TouchButtonsBuilderFactory.jnew_0 <- function() { this <- JR.newObject(TouchButtonsBuilderFactory.jclass); TouchButtonsBuilderFactory.jinit_0(this); this }

TouchButtonsBuilderFactory.jvm_getInstance_0 <- function(this) {
        return(NoButtonsTouchInputFactory.jm_getInstance_0())
}
JR.defineMethod(TouchButtonsBuilderFactory.jclass, "jm_getInstance_0", TouchButtonsBuilderFactory.jvm_getInstance_0)



