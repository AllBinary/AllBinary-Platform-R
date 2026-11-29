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

AnimationDamageFloaters.jclass <- JR.newClass("AnimationDamageFloaters", function() DamageFloaters.jclass, function() list(),
    list(logUtil = NULL, layerInterface = NULL, animationInterfaceArray = NULL, circularIndexUtil = NULL, dx = 0, dy = 0), FALSE)
AnimationDamageFloaters.jclinitDone <- FALSE
AnimationDamageFloaters.jclinit <- function() {
    if (!AnimationDamageFloaters.jclinitDone) {
        AnimationDamageFloaters.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AnimationDamageFloaters.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

AnimationDamageFloaters.jinit_4 <- function(this, layerInterface, animationInterfaceArray, dx, dy) {
    DamageFloaters.jinit_0(this)
    AnimationDamageFloaters.jfields(this)
        this$animationInterfaceArray <- animationInterfaceArray
        {
            index <- JR.i32(JR.alength(this$animationInterfaceArray) - 1)
            while (index >= 0) {
            JR.send(JR.aget(this$animationInterfaceArray, index), "jm_setFrame_1", JR.i32(JR.send(JR.aget(this$animationInterfaceArray, index), "jm_getSize_0") - 1))
                index <- JR.i32(index - 1)
            }
        }
        this$layerInterface <- layerInterface
        this$circularIndexUtil <- CircularIndexUtil.jm_createInstance_1(JR.alength(this$animationInterfaceArray))
        this$dx <- dx
        this$dy <- dy
    invisible(this)
}
AnimationDamageFloaters.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(AnimationDamageFloaters.jclass); AnimationDamageFloaters.jinit_4(this, jp1, jp2, jp3, jp4); this }

AnimationDamageFloaters.jvm_add_1 <- function(this, damage) {
        i <- JR.send(this$circularIndexUtil, "jm_getIndex_0")
        JR.send(JR.aget(this$animationInterfaceArray, i), "jm_setFrame_1", 0)
        JR.send(this$circularIndexUtil, "jm_next_0")
}
JR.defineMethod(AnimationDamageFloaters.jclass, "jm_add_1", AnimationDamageFloaters.jvm_add_1)

AnimationDamageFloaters.jvm_paint_1 <- function(this, graphics) {
        jcaught1 <- tryCatch({
            viewPosition <- JR.send(this$layerInterface, "jm_getViewPosition_0")
            x <- JR.send(viewPosition, "jm_getX_0")
            y <- JR.send(viewPosition, "jm_getY_0")
            {
                index <- 0
                while (index < JR.alength(this$animationInterfaceArray)) {
                animationInterface <- JR.aget(this$animationInterfaceArray, index)
                if (JR.send(animationInterface, "jm_getFrame_0") < JR.i32(JR.send(animationInterface, "jm_getAnimationSize_0") - 1)) {
                    delta <- JR.imul(JR.send(animationInterface, "jm_getFrame_0"), 20)
                    JR.send(animationInterface, "jm_paintXY_3", graphics, JR.i32(x + this$dx), JR.i32(JR.i32(y - delta) + this$dy))
                    JR.send(animationInterface, "jm_nextFrame_0")
                }
                    index <- JR.i32(index + 1)
                }
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            canvasStrings <- CanvasStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(canvasStrings, "PAINT"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AnimationDamageFloaters.jclass, "jm_paint_1", AnimationDamageFloaters.jvm_paint_1)



