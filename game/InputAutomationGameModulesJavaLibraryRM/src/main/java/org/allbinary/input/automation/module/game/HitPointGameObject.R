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
# package org.allbinary.input.automation.module.game

HitPointGameObject.jclass <- JR.newClass("HitPointGameObject", function() MeteredGameObject.jclass, function() list(HitPointGameObjectInterface.jclass),
    list(damaged = FALSE, closeDeath = FALSE, HP_LABEL = NULL, IS_DAMAGED_LABEL = NULL, IS_CLOSE_DEATH_LABEL = NULL), FALSE)
HitPointGameObject.jclinitDone <- FALSE
HitPointGameObject.jclinit <- function() {
    if (!HitPointGameObject.jclinitDone) {
        HitPointGameObject.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

HitPointGameObject.jfields <- function(this) {
    this$damaged <- FALSE
    this$closeDeath <- FALSE
    this$HP_LABEL <- "HP: "
    this$IS_DAMAGED_LABEL <- "isDamaged: "
    this$IS_CLOSE_DEATH_LABEL <- "isCloseDeath: "
    invisible(NULL)
}

HitPointGameObject.jinit_4 <- function(this, bufferedImage, minX, maxX, y) {
        MeteredGameObject.jinit_4(this, bufferedImage, minX, maxX, y)
        HitPointGameObject.jfields(this)
        if (JR.send(JR.aget(JR.send(this, "jm_getRatios_0"), JR.i32(JR.alength(bufferedImage) - 1)), "jm_doubleValue_0") < 1.0) {
            JR.send(this, "jm_setDamaged_1", TRUE)
        } else {
            JR.send(this, "jm_setDamaged_1", FALSE)
        }
        if (JR.send(JR.aget(JR.send(this, "jm_getRatios_0"), JR.i32(JR.alength(bufferedImage) - 1)), "jm_doubleValue_0") > 0.25) {
            this$closeDeath <- FALSE
        } else {
            this$closeDeath <- TRUE
        }
    invisible(this)
}
HitPointGameObject.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(HitPointGameObject.jclass); HitPointGameObject.jinit_4(this, jp1, jp2, jp3, jp4); this }

HitPointGameObject.jvm_isMoreThan_1 <- function(this, aFloat) {
        if (JR.send(JR.aget(JR.send(this, "jm_getRatios_0"), JR.i32(JR.alength(JR.send(this, "jm_getRatios_0")) - 1)), "jm_doubleValue_0") > aFloat) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(HitPointGameObject.jclass, "jm_isMoreThan_1", HitPointGameObject.jvm_isMoreThan_1)

HitPointGameObject.jvm_isCloseDeath_0 <- function(this) {
        return(this$closeDeath)
}
JR.defineMethod(HitPointGameObject.jclass, "jm_isCloseDeath_0", HitPointGameObject.jvm_isCloseDeath_0)

HitPointGameObject.jvm_setCloseDeath_1 <- function(this, closeDeath) {
        this$closeDeath <- closeDeath
}
JR.defineMethod(HitPointGameObject.jclass, "jm_setCloseDeath_1", HitPointGameObject.jvm_setCloseDeath_1)

HitPointGameObject.jvm_isDamaged_0 <- function(this) {
        return(this$damaged)
}
JR.defineMethod(HitPointGameObject.jclass, "jm_isDamaged_0", HitPointGameObject.jvm_isDamaged_0)

HitPointGameObject.jvm_setDamaged_1 <- function(this, damaged) {
        this$damaged <- damaged
}
JR.defineMethod(HitPointGameObject.jclass, "jm_setDamaged_1", HitPointGameObject.jvm_setDamaged_1)

HitPointGameObject.jvm_toString_0 <- function(this) {
        commonSeps <- CommonSeps.jm_getInstance_0()
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", this$HP_LABEL)
        JR.send(stringBuffer, "jm_append_1", JR.sendSuper(HitPointGameObject.jclass, this, "jm_toString_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(commonSeps, "NEW_LINE"))
        JR.send(stringBuffer, "jm_append_1", this$IS_DAMAGED_LABEL)
        JR.send(stringBuffer, "jm_appendboolean_1", JR.send(this, "jm_isDamaged_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(commonSeps, "NEW_LINE"))
        JR.send(stringBuffer, "jm_append_1", this$IS_CLOSE_DEATH_LABEL)
        JR.send(stringBuffer, "jm_appendboolean_1", JR.send(this, "jm_isCloseDeath_0"))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(HitPointGameObject.jclass, "jm_toString_0", HitPointGameObject.jvm_toString_0)



