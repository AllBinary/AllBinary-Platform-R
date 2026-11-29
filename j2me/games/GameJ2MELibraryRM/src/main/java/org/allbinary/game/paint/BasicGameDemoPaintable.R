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

BasicGameDemoPaintable.jclass <- JR.newClass("BasicGameDemoPaintable", function() StatePaintable.jclass, function() list(),
    list(mainDemoStatePaintable = NULL, ownershipPaintable = NULL, helpPaintableInterface = NULL, currentStatePaintable = NULL), FALSE)
BasicGameDemoPaintable.jclinitDone <- FALSE
BasicGameDemoPaintable.jclinit <- function() {
    if (!BasicGameDemoPaintable.jclinitDone) {
        BasicGameDemoPaintable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicGameDemoPaintable.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$currentStatePaintable <- NullPaintable.jm_getInstance_0()
    invisible(NULL)
}

BasicGameDemoPaintable.jinit_3 <- function(this, mainDemoStatePaintable, ownershipPaintable, helpPaintableInterface) {
    StatePaintable.jinit_0(this)
    BasicGameDemoPaintable.jfields(this)
        this$mainDemoStatePaintable <- mainDemoStatePaintable
        JR.send(this, "jm_setCurrentStatePaintable_1", NullPaintable.jm_getInstance_0())
        this$ownershipPaintable <- ownershipPaintable
        this$helpPaintableInterface <- helpPaintableInterface
    invisible(this)
}
BasicGameDemoPaintable.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(BasicGameDemoPaintable.jclass); BasicGameDemoPaintable.jinit_3(this, jp1, jp2, jp3); this }

BasicGameDemoPaintable.jvm_setState_1 <- function(this, state) {
        if (state == 0) {
            JR.send(this, "jm_setCurrentStatePaintable_1", JR.send(this, "jm_getMainDemoStatePaintable_0"))
        } else if (state == 1) {
            JR.send(this, "jm_setCurrentStatePaintable_1", this$helpPaintableInterface)
        } else {
            JR.send(this, "jm_setCurrentStatePaintable_1", this$ownershipPaintable)
        }
}
JR.defineMethod(BasicGameDemoPaintable.jclass, "jm_setState_1", BasicGameDemoPaintable.jvm_setState_1)

BasicGameDemoPaintable.jvm_paint_1 <- function(this, graphics) {
        JR.send(JR.send(this, "jm_getCurrentStatePaintable_0"), "jm_paint_1", graphics)
}
JR.defineMethod(BasicGameDemoPaintable.jclass, "jm_paint_1", BasicGameDemoPaintable.jvm_paint_1)

BasicGameDemoPaintable.jvm_getHelpPaintableInterface_0 <- function(this) {
        return(this$helpPaintableInterface)
}
JR.defineMethod(BasicGameDemoPaintable.jclass, "jm_getHelpPaintableInterface_0", BasicGameDemoPaintable.jvm_getHelpPaintableInterface_0)

BasicGameDemoPaintable.jvm_setCurrentStatePaintable_1 <- function(this, currentStatePaintable) {
        this$currentStatePaintable <- currentStatePaintable
}
JR.defineMethod(BasicGameDemoPaintable.jclass, "jm_setCurrentStatePaintable_1", BasicGameDemoPaintable.jvm_setCurrentStatePaintable_1)

BasicGameDemoPaintable.jvm_getCurrentStatePaintable_0 <- function(this) {
        return(this$currentStatePaintable)
}
JR.defineMethod(BasicGameDemoPaintable.jclass, "jm_getCurrentStatePaintable_0", BasicGameDemoPaintable.jvm_getCurrentStatePaintable_0)

BasicGameDemoPaintable.jvm_getMainDemoStatePaintable_0 <- function(this) {
        return(this$mainDemoStatePaintable)
}
JR.defineMethod(BasicGameDemoPaintable.jclass, "jm_getMainDemoStatePaintable_0", BasicGameDemoPaintable.jvm_getMainDemoStatePaintable_0)



