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
# package org.allbinary.game.layer.hud.basic

ImageHealthGraphic.jclass <- JR.newClass("ImageHealthGraphic", function() HealthGraphic.jclass, function() list(),
    list(image = NULL), FALSE)
ImageHealthGraphic.jclinitDone <- FALSE
ImageHealthGraphic.jclinit <- function() {
    if (!ImageHealthGraphic.jclinitDone) {
        ImageHealthGraphic.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ImageHealthGraphic.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

ImageHealthGraphic.jinit_4 <- function(this, animationInterface, healthInterface, location, direction) {
        HealthGraphic.jinit_4(this, animationInterface, healthInterface, location, direction)
        ImageHealthGraphic.jfields(this)
        this$image <- JR.newArray(NULL, JR.send(this$healthInterface, "jm_getMaxHealth_0"))
        imageCacheFactory <- ImageCacheFactory.jm_getInstance_0()
        {
            numOfHealth <- 0
            while (numOfHealth <= this$max) {
            JR.aset(this$image, numOfHealth, JR.send(imageCacheFactory, "jm_get_3", this, JR.i32(numOfHealth + JR.imul(1, 10)), 10))
                numOfHealth <- JR.i32(numOfHealth + 1)
            }
        }
        {
            numOfHealth <- 0
            while (numOfHealth <= this$max) {
            {
                index <- 0
                while (index < numOfHealth) {
                JR.send(this$animationInterface, "jm_paint_3", JR.send(JR.aget(this$image, numOfHealth), "jm_getGraphics_0"), JR.imul(numOfHealth, 10), 0)
                    index <- JR.i32(index + 1)
                }
            }
                numOfHealth <- JR.i32(numOfHealth + 1)
            }
        }
    invisible(this)
}
ImageHealthGraphic.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(ImageHealthGraphic.jclass); ImageHealthGraphic.jinit_4(this, jp1, jp2, jp3, jp4); this }

ImageHealthGraphic.jvm_paint_1 <- function(this, graphics) {
        JR.send(graphics, "jm_drawImage_4", JR.aget(this$image, this$max), this$x, this$y, Anchor.jstatic_TOP_LEFT())
}
JR.defineMethod(ImageHealthGraphic.jclass, "jm_paint_1", ImageHealthGraphic.jvm_paint_1)



