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
# package org.allbinary.media.image.comparison.motion

ConstrainedMotionRectanglesResultsCacheSingleton.jclass <- JR.newClass("ConstrainedMotionRectanglesResultsCacheSingleton", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
ConstrainedMotionRectanglesResultsCacheSingleton.jcell_cacheInterface <- NULL
ConstrainedMotionRectanglesResultsCacheSingleton.jclinitDone <- FALSE
ConstrainedMotionRectanglesResultsCacheSingleton.jclinit <- function() {
    if (!ConstrainedMotionRectanglesResultsCacheSingleton.jclinitDone) {
        ConstrainedMotionRectanglesResultsCacheSingleton.jclinitDone <<- TRUE
        ConstrainedMotionRectanglesResultsCacheSingleton.jcell_cacheInterface <<- NULL
        (function() {
        logUtil <- LogUtil.jm_getInstance_0()
        commonStrings <- CommonStrings.jm_getInstance_0()
        STATIC_BLOCK <- "Static Block"
        instance <- "MotionRectanglesResultsCacheSingleton"
        jcaught1 <- tryCatch({
            JR.send(logUtil, "jm_putF_3", JR.get(commonStrings, "START"), instance, STATIC_BLOCK)
            ConstrainedMotionRectanglesResultsCacheSingleton.jsetstatic_cacheInterface(CacheInterfaceFactory.jm_getInstance_2(JR.get(CacheTypeFactory.jm_getInstance_0(), "CACHE"), JR.get(CachePolicyFactory.jm_getInstance_0(), "ONE_MINUTE_FIVE_MAX")))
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
ConstrainedMotionRectanglesResultsCacheSingleton.jstatic_cacheInterface <- function() { ConstrainedMotionRectanglesResultsCacheSingleton.jclinit(); ConstrainedMotionRectanglesResultsCacheSingleton.jcell_cacheInterface }
ConstrainedMotionRectanglesResultsCacheSingleton.jsetstatic_cacheInterface <- function(jvalue) { ConstrainedMotionRectanglesResultsCacheSingleton.jclinit(); ConstrainedMotionRectanglesResultsCacheSingleton.jcell_cacheInterface <<- jvalue; invisible(jvalue) }

ConstrainedMotionRectanglesResultsCacheSingleton.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

ConstrainedMotionRectanglesResultsCacheSingleton.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ConstrainedMotionRectanglesResultsCacheSingleton.jfields(this)
    invisible(this)
}
ConstrainedMotionRectanglesResultsCacheSingleton.jnew_0 <- function() { this <- JR.newObject(ConstrainedMotionRectanglesResultsCacheSingleton.jclass); ConstrainedMotionRectanglesResultsCacheSingleton.jinit_0(this); this }

ConstrainedMotionRectanglesResultsCacheSingleton.jm_getInstance_0 <- function() {
        return(ConstrainedMotionRectanglesResultsCacheSingleton.jstatic_cacheInterface())
}



