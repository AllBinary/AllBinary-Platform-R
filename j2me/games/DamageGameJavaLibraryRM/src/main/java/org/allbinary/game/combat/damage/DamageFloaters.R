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
# package org.allbinary.game.combat.damage

DamageFloaters.jclass <- JR.newClass("DamageFloaters", function() Paintable.jclass, function() list(),
    list(), FALSE)
DamageFloaters.jcell_SINGLETON <- NULL
DamageFloaters.jclinitDone <- FALSE
DamageFloaters.jclinit <- function() {
    if (!DamageFloaters.jclinitDone) {
        DamageFloaters.jclinitDone <<- TRUE
        DamageFloaters.jcell_SINGLETON <<- DamageFloaters.jnew_0()
    }
    invisible(NULL)
}
DamageFloaters.jstatic_SINGLETON <- function() { DamageFloaters.jclinit(); DamageFloaters.jcell_SINGLETON }
DamageFloaters.jsetstatic_SINGLETON <- function(jvalue) { DamageFloaters.jclinit(); DamageFloaters.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

DamageFloaters.jfields <- function(this) {
    invisible(NULL)
}
DamageFloaters.jinit_0 <- function(this) {
    Paintable.jinit_0(this)
    DamageFloaters.jfields(this)
    invisible(this)
}
DamageFloaters.jnew_0 <- function() { this <- JR.newObject(DamageFloaters.jclass); DamageFloaters.jinit_0(this); this }

DamageFloaters.jm_getInstance_0 <- function() {
        return(DamageFloaters.jstatic_SINGLETON())
}

DamageFloaters.jvm_add_1 <- function(this, damage) {
}
JR.defineMethod(DamageFloaters.jclass, "jm_add_1", DamageFloaters.jvm_add_1)



