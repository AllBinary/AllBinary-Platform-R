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

BaseMenuBehavior.jclass <- JR.newClass("BaseMenuBehavior", function() JObject.jclass, function() list(),
    list(), FALSE)
BaseMenuBehavior.jcell_instance <- NULL
BaseMenuBehavior.jclinitDone <- FALSE
BaseMenuBehavior.jclinit <- function() {
    if (!BaseMenuBehavior.jclinitDone) {
        BaseMenuBehavior.jclinitDone <<- TRUE
        BaseMenuBehavior.jcell_instance <<- BaseMenuBehavior.jnew_0()
    }
    invisible(NULL)
}
BaseMenuBehavior.jstatic_instance <- function() { BaseMenuBehavior.jclinit(); BaseMenuBehavior.jcell_instance }
BaseMenuBehavior.jsetstatic_instance <- function(jvalue) { BaseMenuBehavior.jclinit(); BaseMenuBehavior.jcell_instance <<- jvalue; invisible(jvalue) }

BaseMenuBehavior.jfields <- function(this) {
    invisible(NULL)
}
BaseMenuBehavior.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BaseMenuBehavior.jfields(this)
    invisible(this)
}
BaseMenuBehavior.jnew_0 <- function() { this <- JR.newObject(BaseMenuBehavior.jclass); BaseMenuBehavior.jinit_0(this); this }

BaseMenuBehavior.jm_getInstance_0 <- function() {
        return(BaseMenuBehavior.jstatic_instance())
}

BaseMenuBehavior.jvm_onDisplayChangeEvent_2 <- function(this, allBinaryGameCanvas, displayChangeEvent) {
}
JR.defineMethod(BaseMenuBehavior.jclass, "jm_onDisplayChangeEvent_2", BaseMenuBehavior.jvm_onDisplayChangeEvent_2)

BaseMenuBehavior.jvm_initSpecialPaint_1 <- function(this, allBinaryGameCanvas) {
        JR.send(allBinaryGameCanvas, "jm_setNonBotPaintableP_1", NullPaintable.jm_getInstance_0())
}
JR.defineMethod(BaseMenuBehavior.jclass, "jm_initSpecialPaint_1", BaseMenuBehavior.jvm_initSpecialPaint_1)

BaseMenuBehavior.jvm_initMenu_1 <- function(this, allBinaryGameCanvas) {
}
JR.defineMethod(BaseMenuBehavior.jclass, "jm_initMenu_1", BaseMenuBehavior.jvm_initMenu_1)

BaseMenuBehavior.jvm_updateMenu_1 <- function(this, allBinaryGameCanvas) {
}
JR.defineMethod(BaseMenuBehavior.jclass, "jm_updateMenu_1", BaseMenuBehavior.jvm_updateMenu_1)

BaseMenuBehavior.jvm_popupMenu_1 <- function(this, allBinaryGameCanvas) {
}
JR.defineMethod(BaseMenuBehavior.jclass, "jm_popupMenu_1", BaseMenuBehavior.jvm_popupMenu_1)

BaseMenuBehavior.jvm_closeMenu_1 <- function(this, allBinaryGameCanvas) {
}
JR.defineMethod(BaseMenuBehavior.jclass, "jm_closeMenu_1", BaseMenuBehavior.jvm_closeMenu_1)



