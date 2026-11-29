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
# package org.allbinary.game.displayable.canvas

OverlayPaintable.jclass <- JR.newClass("OverlayPaintable", function() InitUpdatePaintable.jclass, function() list(),
    list(logUtil = NULL), FALSE)
OverlayPaintable.jclinitDone <- FALSE
OverlayPaintable.jclinit <- function() {
    if (!OverlayPaintable.jclinitDone) {
        OverlayPaintable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

OverlayPaintable.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

OverlayPaintable.jinit_0 <- function(this) {
    InitUpdatePaintable.jinit_0(this)
    OverlayPaintable.jfields(this)
    invisible(this)
}
OverlayPaintable.jnew_0 <- function() { this <- JR.newObject(OverlayPaintable.jclass); OverlayPaintable.jinit_0(this); this }

OverlayPaintable.jvm_update_0 <- function(this) {
        jcaught1 <- tryCatch({
            invisible(NULL)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "UPDATE"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(OverlayPaintable.jclass, "jm_update_0", OverlayPaintable.jvm_update_0)

OverlayPaintable.jvm_paint_1 <- function(this, graphics) {
}
JR.defineMethod(OverlayPaintable.jclass, "jm_paint_1", OverlayPaintable.jvm_paint_1)



