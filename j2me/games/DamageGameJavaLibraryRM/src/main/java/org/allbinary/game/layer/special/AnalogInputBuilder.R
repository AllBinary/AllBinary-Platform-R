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
# package org.allbinary.game.layer.special

AnalogInputBuilder.jclass <- JR.newClass("AnalogInputBuilder", function() JObject.jclass, function() list(),
    list(), FALSE)
AnalogInputBuilder.jcell_instance <- NULL
AnalogInputBuilder.jclinitDone <- FALSE
AnalogInputBuilder.jclinit <- function() {
    if (!AnalogInputBuilder.jclinitDone) {
        AnalogInputBuilder.jclinitDone <<- TRUE
        AnalogInputBuilder.jcell_instance <<- AnalogInputBuilder.jnew_0()
    }
    invisible(NULL)
}
AnalogInputBuilder.jstatic_instance <- function() { AnalogInputBuilder.jclinit(); AnalogInputBuilder.jcell_instance }
AnalogInputBuilder.jsetstatic_instance <- function(jvalue) { AnalogInputBuilder.jclinit(); AnalogInputBuilder.jcell_instance <<- jvalue; invisible(jvalue) }

AnalogInputBuilder.jfields <- function(this) {
    invisible(NULL)
}
AnalogInputBuilder.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AnalogInputBuilder.jfields(this)
    invisible(this)
}
AnalogInputBuilder.jnew_0 <- function() { this <- JR.newObject(AnalogInputBuilder.jclass); AnalogInputBuilder.jinit_0(this); this }

AnalogInputBuilder.jm_getInstance_0 <- function() {
        return(AnalogInputBuilder.jstatic_instance())
}

AnalogInputBuilder.jvm_disable_2 <- function(this, inputProcessorArray, collidableDestroyableDamageableLayer) {
        JR.aset(inputProcessorArray, Canvas.jstatic_UP(), SpecialUpGameInputProcessor.jnew_1(collidableDestroyableDamageableLayer))
        JR.aset(inputProcessorArray, Canvas.jstatic_DOWN(), SpecialDownGameInputProcessor.jnew_1(collidableDestroyableDamageableLayer))
        JR.aset(inputProcessorArray, Canvas.jstatic_RIGHT(), SpecialRightGameInputProcessor.jnew_1(collidableDestroyableDamageableLayer))
        JR.aset(inputProcessorArray, Canvas.jstatic_LEFT(), SpecialLeftGameInputProcessor.jnew_1(collidableDestroyableDamageableLayer))
        JR.aset(inputProcessorArray, Canvas.jstatic_KEY_NUM0(), Special1GameInputProcessor.jnew_1(collidableDestroyableDamageableLayer))
        JR.aset(inputProcessorArray, Canvas.jstatic_KEY_NUM5(), Special3GameInputProcessor.jnew_1(collidableDestroyableDamageableLayer))
}
JR.defineMethod(AnalogInputBuilder.jclass, "jm_disable_2", AnalogInputBuilder.jvm_disable_2)

AnalogInputBuilder.jvm_enable_2 <- function(this, inputProcessorArray, collidableDestroyableDamageableLayer) {
        JR.aset(inputProcessorArray, Canvas.jstatic_UP(), SpecialAnalogUpGameInputProcessor.jnew_1(collidableDestroyableDamageableLayer))
        JR.aset(inputProcessorArray, Canvas.jstatic_DOWN(), SpecialAnalogDownGameInputProcessor.jnew_1(collidableDestroyableDamageableLayer))
        JR.aset(inputProcessorArray, Canvas.jstatic_RIGHT(), SpecialAnalogRightGameInputProcessor.jnew_1(collidableDestroyableDamageableLayer))
        JR.aset(inputProcessorArray, Canvas.jstatic_LEFT(), SpecialAnalogLeftGameInputProcessor.jnew_1(collidableDestroyableDamageableLayer))
        JR.aset(inputProcessorArray, Canvas.jstatic_KEY_NUM0(), SpecialAnalogLeftTriggerGameInputProcessor.jnew_1(collidableDestroyableDamageableLayer))
        JR.aset(inputProcessorArray, Canvas.jstatic_KEY_NUM5(), SpecialAnalogRightTriggerGameInputProcessor.jnew_1(collidableDestroyableDamageableLayer))
}
JR.defineMethod(AnalogInputBuilder.jclass, "jm_enable_2", AnalogInputBuilder.jvm_enable_2)



