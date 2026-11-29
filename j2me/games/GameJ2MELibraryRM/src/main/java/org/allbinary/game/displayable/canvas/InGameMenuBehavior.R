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
# package org.allbinary.game.displayable.canvas

InGameMenuBehavior.jclass <- JR.newClass("InGameMenuBehavior", function() BaseMenuBehavior.jclass, function() list(),
    list(), FALSE)
InGameMenuBehavior.jcell_instanceC <- NULL
InGameMenuBehavior.jclinitDone <- FALSE
InGameMenuBehavior.jclinit <- function() {
    if (!InGameMenuBehavior.jclinitDone) {
        InGameMenuBehavior.jclinitDone <<- TRUE
        InGameMenuBehavior.jcell_instanceC <<- InGameMenuBehavior.jnew_0()
    }
    invisible(NULL)
}
InGameMenuBehavior.jstatic_instanceC <- function() { InGameMenuBehavior.jclinit(); InGameMenuBehavior.jcell_instanceC }
InGameMenuBehavior.jsetstatic_instanceC <- function(jvalue) { InGameMenuBehavior.jclinit(); InGameMenuBehavior.jcell_instanceC <<- jvalue; invisible(jvalue) }

InGameMenuBehavior.jfields <- function(this) {
    invisible(NULL)
}
InGameMenuBehavior.jinit_0 <- function(this) {
    BaseMenuBehavior.jinit_0(this)
    InGameMenuBehavior.jfields(this)
    invisible(this)
}
InGameMenuBehavior.jnew_0 <- function() { this <- JR.newObject(InGameMenuBehavior.jclass); InGameMenuBehavior.jinit_0(this); this }

InGameMenuBehavior.jm_getInstance_0 <- function() {
        return(InGameMenuBehavior.jstatic_instanceC())
}

InGameMenuBehavior.jvm_onDisplayChangeEvent_2 <- function(this, allBinaryGameCanvas, displayChangeEvent) {
        JR.send(allBinaryGameCanvas, "jm_updateMenuFromEvent_1", displayChangeEvent)
}
JR.defineMethod(InGameMenuBehavior.jclass, "jm_onDisplayChangeEvent_2", InGameMenuBehavior.jvm_onDisplayChangeEvent_2)

InGameMenuBehavior.jvm_initSpecialPaint_1 <- function(this, allBinaryGameCanvas) {
        JR.send(allBinaryGameCanvas, "jm_setNonBotPaintableP_1", GameCanvasNonBotPaintable.jnew_1(allBinaryGameCanvas))
}
JR.defineMethod(InGameMenuBehavior.jclass, "jm_initSpecialPaint_1", InGameMenuBehavior.jvm_initSpecialPaint_1)

InGameMenuBehavior.jvm_initMenu_1 <- function(this, allBinaryGameCanvas) {
        JR.send(allBinaryGameCanvas, "jm_initMenu2_0")
}
JR.defineMethod(InGameMenuBehavior.jclass, "jm_initMenu_1", InGameMenuBehavior.jvm_initMenu_1)

InGameMenuBehavior.jvm_updateMenu_1 <- function(this, allBinaryGameCanvas) {
        JR.send(allBinaryGameCanvas, "jm_initMenu2_0")
}
JR.defineMethod(InGameMenuBehavior.jclass, "jm_updateMenu_1", InGameMenuBehavior.jvm_updateMenu_1)

InGameMenuBehavior.jvm_popupMenu_1 <- function(this, allBinaryGameCanvas) {
        JR.send(allBinaryGameCanvas, "jm_popupMenu2_0")
}
JR.defineMethod(InGameMenuBehavior.jclass, "jm_popupMenu_1", InGameMenuBehavior.jvm_popupMenu_1)

InGameMenuBehavior.jvm_closeMenu_1 <- function(this, allBinaryGameCanvas) {
        JR.send(allBinaryGameCanvas, "jm_closeMenu2_0")
}
JR.defineMethod(InGameMenuBehavior.jclass, "jm_closeMenu_1", InGameMenuBehavior.jvm_closeMenu_1)



