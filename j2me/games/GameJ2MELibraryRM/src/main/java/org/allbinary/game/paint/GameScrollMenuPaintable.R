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
# package org.allbinary.game.paint

GameScrollMenuPaintable.jclass <- JR.newClass("GameScrollMenuPaintable", function() BasicGameDemoPaintable.jclass, function() list(ColorChangeListener.jclass),
    list(), FALSE)
GameScrollMenuPaintable.jclinitDone <- FALSE
GameScrollMenuPaintable.jclinit <- function() {
    if (!GameScrollMenuPaintable.jclinitDone) {
        GameScrollMenuPaintable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GameScrollMenuPaintable.jfields <- function(this) {
    invisible(NULL)
}

GameScrollMenuPaintable.jinit_4 <- function(this, mainDemoStatePaintable, ownershipPaintable, helpPaintableInterface, basicColor) {
        BasicGameDemoPaintable.jinit_3(this, mainDemoStatePaintable, ownershipPaintable, helpPaintableInterface)
        GameScrollMenuPaintable.jfields(this)
        JR.send(this, "jm_setColor_1", basicColor)
        JR.send(ColorChangeEventHandler.jm_getInstance_0(), "jm_addListenerInterface_1", this)
    invisible(this)
}
GameScrollMenuPaintable.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(GameScrollMenuPaintable.jclass); GameScrollMenuPaintable.jinit_4(this, jp1, jp2, jp3, jp4); this }

GameScrollMenuPaintable.jvm_setState_1 <- function(this, state) {
        JR.send(this, "jm_setCurrentStatePaintable_1", JR.send(this, "jm_getMainDemoStatePaintable_0"))
}
JR.defineMethod(GameScrollMenuPaintable.jclass, "jm_setState_1", GameScrollMenuPaintable.jvm_setState_1)

GameScrollMenuPaintable.jvm_onEvent_1 <- function(this, eventObject) {
}
JR.defineMethod(GameScrollMenuPaintable.jclass, "jm_onEvent_1", GameScrollMenuPaintable.jvm_onEvent_1)

GameScrollMenuPaintable.jvm_setColor_1 <- function(this, basicColor) {
        mainGameDemoStatePaintable <- JR.send(this, "jm_getMainDemoStatePaintable_0")
        formPaintable <- JR.send(mainGameDemoStatePaintable, "jm_getMenuPaintableInterface_0")
        scrollSelectionForm <- JR.send(formPaintable, "jm_getForm_0")
        JR.send(JR.send(mainGameDemoStatePaintable, "jm_getOwnershipPaintableInterface_0"), "jm_setBasicColorP_1", basicColor)
        JR.send(scrollSelectionForm, "jm_setButtonBasicColor_1", basicColor)
        item <- NULL
        stringComponent <- NULL
        {
            index <- JR.i32(JR.send(scrollSelectionForm, "jm_size_0") - 1)
            while (index >= 0) {
            item <- JR.send(scrollSelectionForm, "jm_get_1", index)
            stringComponent <- JR.send(item, "jm_getLabelStringComponent_0")
            if (!is.null(stringComponent)) {
                JR.send(stringComponent, "jm_setForegroundBasicColor_1", basicColor)
            }
                index <- JR.i32(index - 1)
            }
        }
}
JR.defineMethod(GameScrollMenuPaintable.jclass, "jm_setColor_1", GameScrollMenuPaintable.jvm_setColor_1)



