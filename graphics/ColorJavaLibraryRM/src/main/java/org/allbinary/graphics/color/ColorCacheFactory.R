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
# package org.allbinary.graphics.color

ColorCacheFactory.jclass <- JR.newClass("ColorCacheFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
ColorCacheFactory.jcell_cacheInterface <- NULL
ColorCacheFactory.jclinitDone <- FALSE
ColorCacheFactory.jclinit <- function() {
    if (!ColorCacheFactory.jclinitDone) {
        ColorCacheFactory.jclinitDone <<- TRUE
        ColorCacheFactory.jcell_cacheInterface <<- NULL
        (function() {
        logUtil <- LogUtil.jm_getInstance_0()
        commonStrings <- CommonStrings.jm_getInstance_0()
        STATIC_BLOCK <- "Static Block"
        jcaught1 <- tryCatch({
            JR.send(logUtil, "jm_putF_3", JR.get(commonStrings, "START"), "ColorCacheFactory", STATIC_BLOCK)
            ColorCacheFactory.jsetstatic_cacheInterface(AutomaticCacheInterfaceFactory.jm_getInstance_3(ColorCacheableFactory.jnew_0(), JR.get(CacheTypeFactory.jm_getInstance_0(), "CACHE"), JR.get(CachePolicyFactory.jm_getInstance_0(), "THIRTY_MINUTES_TEN_THOUSAND_MAX")))
            JR.send(logUtil, "jm_putF_3", JR.get(commonStrings, "END"), "ColorCacheFactory", STATIC_BLOCK)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), "ColorCacheFactory", STATIC_BLOCK, e)
            } else JR.throw(jcaught1)
        }
        })()
    }
    invisible(NULL)
}
ColorCacheFactory.jstatic_cacheInterface <- function() { ColorCacheFactory.jclinit(); ColorCacheFactory.jcell_cacheInterface }
ColorCacheFactory.jsetstatic_cacheInterface <- function(jvalue) { ColorCacheFactory.jclinit(); ColorCacheFactory.jcell_cacheInterface <<- jvalue; invisible(jvalue) }

ColorCacheFactory.jfields <- function(this) {
    invisible(NULL)
}

ColorCacheFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ColorCacheFactory.jfields(this)
    invisible(this)
}
ColorCacheFactory.jnew_0 <- function() { this <- JR.newObject(ColorCacheFactory.jclass); ColorCacheFactory.jinit_0(this); this }

ColorCacheFactory.jm_getInstance_0 <- function() {
        return(ColorCacheFactory.jstatic_cacheInterface())
}



