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
# package org.allbinary.media.image.comparison.pixel

PixelDeltaFactory.jclass <- JR.newClass("PixelDeltaFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
PixelDeltaFactory.jcell_cacheInterface <- NULL
PixelDeltaFactory.jclinitDone <- FALSE
PixelDeltaFactory.jclinit <- function() {
    if (!PixelDeltaFactory.jclinitDone) {
        PixelDeltaFactory.jclinitDone <<- TRUE
        PixelDeltaFactory.jcell_cacheInterface <<- NULL
        (function() {
        logUtil <- LogUtil.jm_getInstance_0()
        commonStrings <- CommonStrings.jm_getInstance_0()
        STATIC_BLOCK <- "Static Block"
        instance <- "PixelDeltaFactory"
        jcaught1 <- tryCatch({
            JR.send(logUtil, "jm_putF_3", JR.get(commonStrings, "START"), instance, STATIC_BLOCK)
            PixelDeltaFactory.jsetstatic_cacheInterface(CacheInterfaceFactory.jm_getInstance_2(JR.get(CacheTypeFactory.jm_getInstance_0(), "CACHE"), JR.get(CachePolicyFactory.jm_getInstance_0(), "THIRTY_MINUTES_TEN_THOUSAND_MAX")))
            JR.send(logUtil, "jm_putF_3", JR.get(commonStrings, "END"), instance, STATIC_BLOCK)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), instance, STATIC_BLOCK, e)
            } else JR.throw(jcaught1)
        }
        })()
    }
    invisible(NULL)
}
PixelDeltaFactory.jstatic_cacheInterface <- function() { PixelDeltaFactory.jclinit(); PixelDeltaFactory.jcell_cacheInterface }
PixelDeltaFactory.jsetstatic_cacheInterface <- function(jvalue) { PixelDeltaFactory.jclinit(); PixelDeltaFactory.jcell_cacheInterface <<- jvalue; invisible(jvalue) }

PixelDeltaFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

PixelDeltaFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PixelDeltaFactory.jfields(this)
    invisible(this)
}
PixelDeltaFactory.jnew_0 <- function() { this <- JR.newObject(PixelDeltaFactory.jclass); PixelDeltaFactory.jinit_0(this); this }

PixelDeltaFactory.jm_getInstance_4 <- function(x, y, rgb1, rgb2) {
        point <- JR.send(PointFactory.jm_getInstance_0(), "jm_createXY_2", x, y)
        colorDelta <- ColorDeltaFactory.jm_getInstance_2(rgb1, rgb2)
        pixelDelta <- JR.send(PixelDeltaFactory.jstatic_cacheInterface(), "jm_get_1", PixelDelta.jm_getKey_2(point, colorDelta))
        if (is.null(pixelDelta)) {
            pixelDelta <- PixelDelta.jnew_2(point, colorDelta)
        }
        return(pixelDelta)
}



