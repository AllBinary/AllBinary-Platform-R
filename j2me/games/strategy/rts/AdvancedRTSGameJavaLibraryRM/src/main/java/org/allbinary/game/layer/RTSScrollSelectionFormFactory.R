# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.layer

RTSScrollSelectionFormFactory.jclass <- JR.newClass("RTSScrollSelectionFormFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
RTSScrollSelectionFormFactory.jclinitDone <- FALSE
RTSScrollSelectionFormFactory.jclinit <- function() {
    if (!RTSScrollSelectionFormFactory.jclinitDone) {
        RTSScrollSelectionFormFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

RTSScrollSelectionFormFactory.jfields <- function(this) {
    invisible(NULL)
}
RTSScrollSelectionFormFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    RTSScrollSelectionFormFactory.jfields(this)
    invisible(this)
}
RTSScrollSelectionFormFactory.jnew_0 <- function() { this <- JR.newObject(RTSScrollSelectionFormFactory.jclass); RTSScrollSelectionFormFactory.jinit_0(this); this }

RTSScrollSelectionFormFactory.jm_getInstance_2 <- function(formLabel, items) {
        basicColorFactory <- BasicColorFactory.jm_getInstance_0()
        touchButtonLocationHelper <- TouchButtonLocationHelper.jnew_0()
        displayInfo <- DisplayInfoSingleton.jm_getInstance_0()
        menuX <- JR.i32(JR.get(CommonButtons.jm_getInstance_0(), "STANDARD_BUTTON_SIZE") + JR.send(touchButtonLocationHelper, "jm_getColumnsRemainderHalf_0"))
        width <- JR.i32(JR.send(displayInfo, "jm_getLastWidth_0") - (JR.imul(menuX, 2)))
        menuRectangle <- Rectangle.jnew_3(JR.send(PointFactory.jm_getInstance_0(), "jm_createXY_2", menuX, 16), width, JR.get(CommonButtons.jm_getInstance_0(), "STANDARD_BUTTON_SIZE"))
        return(MultipleScrollSelectionHorizontalForm.jm_createForm_7(formLabel, items, menuRectangle, JR.get(FormTypeFactory.jm_getInstance_0(), "HORIZONTAL_FORM"), 0, JR.get(basicColorFactory, "BLACK"), JR.get(basicColorFactory, "WHITE")))
}



