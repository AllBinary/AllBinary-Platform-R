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

AllMotionRectanglesResultsCacheSingleton.jclass <- JR.newClass("AllMotionRectanglesResultsCacheSingleton", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
AllMotionRectanglesResultsCacheSingleton.jcell_cacheInterface <- NULL
AllMotionRectanglesResultsCacheSingleton.jclinitDone <- FALSE
AllMotionRectanglesResultsCacheSingleton.jclinit <- function() {
    if (!AllMotionRectanglesResultsCacheSingleton.jclinitDone) {
        AllMotionRectanglesResultsCacheSingleton.jclinitDone <<- TRUE
        AllMotionRectanglesResultsCacheSingleton.jcell_cacheInterface <<- NULL
        (function() {
        logUtil <- LogUtil.jm_getInstance_0()
        commonStrings <- CommonStrings.jm_getInstance_0()
        STATIC_BLOCK <- "Static Block"
        instance <- "MotionRectanglesResultsCacheSingleton"
        jcaught1 <- tryCatch({
            JR.send(logUtil, "jm_putF_3", JR.get(commonStrings, "START"), instance, STATIC_BLOCK)
            AllMotionRectanglesResultsCacheSingleton.jsetstatic_cacheInterface(CacheInterfaceFactory.jm_getInstance_2(JR.get(CacheTypeFactory.jm_getInstance_0(), "CACHE"), JR.get(CachePolicyFactory.jm_getInstance_0(), "ONE_MINUTE_FIVE_MAX")))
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
AllMotionRectanglesResultsCacheSingleton.jstatic_cacheInterface <- function() { AllMotionRectanglesResultsCacheSingleton.jclinit(); AllMotionRectanglesResultsCacheSingleton.jcell_cacheInterface }
AllMotionRectanglesResultsCacheSingleton.jsetstatic_cacheInterface <- function(jvalue) { AllMotionRectanglesResultsCacheSingleton.jclinit(); AllMotionRectanglesResultsCacheSingleton.jcell_cacheInterface <<- jvalue; invisible(jvalue) }

AllMotionRectanglesResultsCacheSingleton.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

AllMotionRectanglesResultsCacheSingleton.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AllMotionRectanglesResultsCacheSingleton.jfields(this)
    invisible(this)
}
AllMotionRectanglesResultsCacheSingleton.jnew_0 <- function() { this <- JR.newObject(AllMotionRectanglesResultsCacheSingleton.jclass); AllMotionRectanglesResultsCacheSingleton.jinit_0(this); this }

AllMotionRectanglesResultsCacheSingleton.jm_getInstance_0 <- function() {
        return(AllMotionRectanglesResultsCacheSingleton.jstatic_cacheInterface())
}



