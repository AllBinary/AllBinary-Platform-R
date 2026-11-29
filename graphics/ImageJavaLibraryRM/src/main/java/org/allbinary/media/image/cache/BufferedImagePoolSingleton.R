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
# package org.allbinary.media.image.cache

BufferedImagePoolSingleton.jclass <- JR.newClass("BufferedImagePoolSingleton", function() JObject.jclass, function() list(),
    list(), FALSE)
BufferedImagePoolSingleton.jcell_poolInterface <- NULL
BufferedImagePoolSingleton.jclinitDone <- FALSE
BufferedImagePoolSingleton.jclinit <- function() {
    if (!BufferedImagePoolSingleton.jclinitDone) {
        BufferedImagePoolSingleton.jclinitDone <<- TRUE
        BufferedImagePoolSingleton.jcell_poolInterface <<- NULL
        (function() {
        logUtil <- LogUtil.jm_getInstance_0()
        commonStrings <- CommonStrings.jm_getInstance_0()
        STATIC_BLOCK <- "Static Block"
        instance <- "BufferedImagePoolSingleton"
        jcaught1 <- tryCatch({
            JR.send(logUtil, "jm_putF_3", JR.get(commonStrings, "START"), instance, STATIC_BLOCK)
            BufferedImagePoolSingleton.jsetstatic_poolInterface(PoolInterfaceFactory.jm_getInstance_3(BufferedImageCacheableFactory.jnew_0(), JR.get(PoolTypeFactory.jm_getInstance_0(), "VECTOR_POOL"), JR.get(CachePolicyFactory.jm_getInstance_0(), "MAX_TIME_THOUSAND_MAX")))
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
BufferedImagePoolSingleton.jstatic_poolInterface <- function() { BufferedImagePoolSingleton.jclinit(); BufferedImagePoolSingleton.jcell_poolInterface }
BufferedImagePoolSingleton.jsetstatic_poolInterface <- function(jvalue) { BufferedImagePoolSingleton.jclinit(); BufferedImagePoolSingleton.jcell_poolInterface <<- jvalue; invisible(jvalue) }

BufferedImagePoolSingleton.jfields <- function(this) {
    invisible(NULL)
}

BufferedImagePoolSingleton.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BufferedImagePoolSingleton.jfields(this)
    invisible(this)
}
BufferedImagePoolSingleton.jnew_0 <- function() { this <- JR.newObject(BufferedImagePoolSingleton.jclass); BufferedImagePoolSingleton.jinit_0(this); this }

BufferedImagePoolSingleton.jm_getInstance_0 <- function() {
        return(BufferedImagePoolSingleton.jstatic_poolInterface())
}



