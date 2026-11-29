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
# package org.allbinary.media.image.comparison.color

ColorDeltaFactory.jclass <- JR.newClass("ColorDeltaFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
ColorDeltaFactory.jcell_cacheInterface <- NULL
ColorDeltaFactory.jclinitDone <- FALSE
ColorDeltaFactory.jclinit <- function() {
    if (!ColorDeltaFactory.jclinitDone) {
        ColorDeltaFactory.jclinitDone <<- TRUE
        ColorDeltaFactory.jcell_cacheInterface <<- NULL
        (function() {
        logUtil <- LogUtil.jm_getInstance_0()
        commonStrings <- CommonStrings.jm_getInstance_0()
        STATIC_BLOCK <- "Static Block"
        instance <- "ColorDeltaFactory"
        jcaught1 <- tryCatch({
            JR.send(logUtil, "jm_putF_3", JR.get(commonStrings, "START"), instance, STATIC_BLOCK)
            ColorDeltaFactory.jsetstatic_cacheInterface(CacheInterfaceFactory.jm_getInstance_2(JR.get(CacheTypeFactory.jm_getInstance_0(), "CACHE"), JR.get(CachePolicyFactory.jm_getInstance_0(), "THIRTY_MINUTES_TEN_THOUSAND_MAX")))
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
ColorDeltaFactory.jstatic_cacheInterface <- function() { ColorDeltaFactory.jclinit(); ColorDeltaFactory.jcell_cacheInterface }
ColorDeltaFactory.jsetstatic_cacheInterface <- function(jvalue) { ColorDeltaFactory.jclinit(); ColorDeltaFactory.jcell_cacheInterface <<- jvalue; invisible(jvalue) }

ColorDeltaFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

ColorDeltaFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ColorDeltaFactory.jfields(this)
    invisible(this)
}
ColorDeltaFactory.jnew_0 <- function() { this <- JR.newObject(ColorDeltaFactory.jclass); ColorDeltaFactory.jinit_0(this); this }

ColorDeltaFactory.jm_getInstance_2 <- function(rgb1, rgb2) {
        colorDelta <- JR.send(ColorDeltaFactory.jstatic_cacheInterface(), "jm_get_1", ColorDelta.jm_getKey_2(rgb1, rgb2))
        if (is.null(colorDelta)) {
            colorDelta <- ColorDelta.jnew_2(rgb1, rgb2)
        }
        return(colorDelta)
}



