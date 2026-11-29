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
# package org.allbinary.game.ag.layer.hud.basic.health

HealthHudWidget.jclass <- JR.newClass("HealthHudWidget", function() BasicHud.jclass, function() list(PaintableInterface.jclass, HealthListenerInterface.jclass),
    list(healthScale = 0, animationInterface = NULL, healthInterface = NULL, max = 0, xArray = NULL, gameTickTimeDelayHelper = NULL, timeDelayHelper = NULL, slowBeatTimeDelayHelper = NULL, mediumBeatTimeDelayHelper = NULL, fastBeatTimeDelayHelper = NULL), FALSE)
HealthHudWidget.jclinitDone <- FALSE
HealthHudWidget.jclinit <- function() {
    if (!HealthHudWidget.jclinitDone) {
        HealthHudWidget.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

HealthHudWidget.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$gameTickTimeDelayHelper <- GameTickTimeDelayHelperFactory.jm_getInstance_0()
    this$timeDelayHelper <- NoTimeDelayHelper.jstatic_SINGLETON()
    this$slowBeatTimeDelayHelper <- TimeDelayHelper.jnew_1(1280)
    this$mediumBeatTimeDelayHelper <- TimeDelayHelper.jnew_1(640)
    this$fastBeatTimeDelayHelper <- TimeDelayHelper.jnew_1(320)
    invisible(NULL)
}

HealthHudWidget.jinit_4 <- function(this, animationInterface, healthInterface, location, direction) {
        BasicHud.jinit_4(this, location, direction, 2, JR.get(BasicColorFactory.jm_getInstance_0(), "WHITE"))
        HealthHudWidget.jfields(this)
        this$animationInterface <- animationInterface
        this$healthInterface <- healthInterface
        JR.send(this$healthInterface, "jm_addListener_1", this)
        this$healthScale <- JR.i32((JR.idiv(JR.send(this$healthInterface, "jm_getMaxHealth_0"), 6)) + 1)
        JR.send(this, "jm_onHealthChange_0")
        this$updateMaxWidth <- JR.imul(JR.send(healthInterface, "jm_getMaxHealth_0"), 16)
        this$updateMaxHeight <- 16
        this$xArray <- JR.newArray(0, 30)
        JR.send(this, "jm_update_0")
    invisible(this)
}
HealthHudWidget.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(HealthHudWidget.jclass); HealthHudWidget.jinit_4(this, jp1, jp2, jp3, jp4); this }

HealthHudWidget.jvm_update_0 <- function(this) {
        if (!is.null(this$xArray)) {
            {
                index <- 0
                while (index < JR.alength(this$xArray)) {
                JR.aset(this$xArray, index, JR.i32(JR.send(this, "jm_getX_0") + (JR.imul(index, 16))))
                    index <- JR.i32(index + 1)
                }
            }
        }
}
JR.defineMethod(HealthHudWidget.jclass, "jm_update_0", HealthHudWidget.jvm_update_0)

HealthHudWidget.jvm_setX_1 <- function(this, x) {
        JR.sendSuper(HealthHudWidget.jclass, this, "jm_setX_1", x)
        JR.send(this, "jm_update_0")
}
JR.defineMethod(HealthHudWidget.jclass, "jm_setX_1", HealthHudWidget.jvm_setX_1)

HealthHudWidget.jvm_onHealthChange_0 <- function(this) {
        this$max <- (JR.idiv(JR.send(this$healthInterface, "jm_getHealth_0"), this$healthScale))
        this$timeDelayHelper <- NoTimeDelayHelper.jstatic_SINGLETON()
        if (this$max <= 1 && JR.send(this$healthInterface, "jm_isAlive_0")) {
            this$max <- 1
            if (JR.i32(this$healthScale - JR.send(this$healthInterface, "jm_getHealth_0")) > JR.idiv((JR.imul(this$healthScale, 2)), 3)) {
                this$timeDelayHelper <- this$slowBeatTimeDelayHelper
            } else if (JR.i32(this$healthScale - JR.send(this$healthInterface, "jm_getHealth_0")) > JR.idiv(this$healthScale, 3)) {
                this$timeDelayHelper <- this$mediumBeatTimeDelayHelper
            } else {
                this$timeDelayHelper <- this$fastBeatTimeDelayHelper
            }
        }
}
JR.defineMethod(HealthHudWidget.jclass, "jm_onHealthChange_0", HealthHudWidget.jvm_onHealthChange_0)

HealthHudWidget.jvm_paint_1 <- function(this, graphics) {
        JR.send(this$myFontProcessor, "jm_process_1", graphics)
        {
            index <- 0
            while (index < this$max) {
            if (JR.send(this$timeDelayHelper, "jm_isTime_1", JR.get(this$gameTickTimeDelayHelper, "startTime"))) {
                JR.send(this$animationInterface, "jm_paintXY_3", graphics, JR.aget(this$xArray, index), JR.send(this, "jm_getY_0"))
            }
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(HealthHudWidget.jclass, "jm_paint_1", HealthHudWidget.jvm_paint_1)

HealthHudWidget.jvm_paintThreed_1 <- function(this, graphics) {
}
JR.defineMethod(HealthHudWidget.jclass, "jm_paintThreed_1", HealthHudWidget.jvm_paintThreed_1)



