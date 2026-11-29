# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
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
# package org.allbinary.game.layer.capital

HudCapital.jclass <- JR.newClass("HudCapital", function() Capital.jclass, function() list(),
    list(capitalGraphic = NULL), FALSE)
HudCapital.jclinitDone <- FALSE
HudCapital.jclinit <- function() {
    if (!HudCapital.jclinitDone) {
        HudCapital.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

HudCapital.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

HudCapital.jinit_1 <- function(this, moneyGraphic) {
    Capital.jinit_0(this)
    HudCapital.jfields(this)
        this$capitalGraphic <- moneyGraphic
    invisible(this)
}
HudCapital.jnew_1 <- function(jp1) { this <- JR.newObject(HudCapital.jclass); HudCapital.jinit_1(this, jp1); this }

HudCapital.jvm_removeMoney_1 <- function(this, points) {
        JR.sendSuper(HudCapital.jclass, this, "jm_removeMoney_1", points)
        JR.send(this$capitalGraphic, "jm_reduce_1", points)
}
JR.defineMethod(HudCapital.jclass, "jm_removeMoney_1", HudCapital.jvm_removeMoney_1)

HudCapital.jvm_getTotalMoney_0 <- function(this) {
        return(JR.send(this$capitalGraphic, "jm_get_0"))
}
JR.defineMethod(HudCapital.jclass, "jm_getTotalMoney_0", HudCapital.jvm_getTotalMoney_0)

HudCapital.jvm_addMoney_1 <- function(this, points) {
        JR.sendSuper(HudCapital.jclass, this, "jm_addMoney_1", points)
        JR.send(this$capitalGraphic, "jm_add_1", points)
}
JR.defineMethod(HudCapital.jclass, "jm_addMoney_1", HudCapital.jvm_addMoney_1)



