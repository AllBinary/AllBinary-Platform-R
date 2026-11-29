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

BufferedImageInfoFactory.jclass <- JR.newClass("BufferedImageInfoFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
BufferedImageInfoFactory.jcell_hashMap <- NULL
BufferedImageInfoFactory.jclinitDone <- FALSE
BufferedImageInfoFactory.jclinit <- function() {
    if (!BufferedImageInfoFactory.jclinitDone) {
        BufferedImageInfoFactory.jclinitDone <<- TRUE
        BufferedImageInfoFactory.jcell_hashMap <<- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
    }
    invisible(NULL)
}
BufferedImageInfoFactory.jstatic_hashMap <- function() { BufferedImageInfoFactory.jclinit(); BufferedImageInfoFactory.jcell_hashMap }
BufferedImageInfoFactory.jsetstatic_hashMap <- function(jvalue) { BufferedImageInfoFactory.jclinit(); BufferedImageInfoFactory.jcell_hashMap <<- jvalue; invisible(jvalue) }

BufferedImageInfoFactory.jfields <- function(this) {
    invisible(NULL)
}

BufferedImageInfoFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BufferedImageInfoFactory.jfields(this)
    invisible(this)
}
BufferedImageInfoFactory.jnew_0 <- function() { this <- JR.newObject(BufferedImageInfoFactory.jclass); BufferedImageInfoFactory.jinit_0(this); this }

BufferedImageInfoFactory.jm_getInstance_3 <- function(width, height, type) {
        stringbuffer <- StringMaker.jnew_0()
        JR.send(stringbuffer, "jm_appendint_1", width)
        JR.send(stringbuffer, "jm_appendint_1", height)
        JR.send(stringbuffer, "jm_appendint_1", type)
        key <- JR.toString(stringbuffer)
        bufferedImageInfo <- JR.send(BufferedImageInfoFactory.jstatic_hashMap(), "jm_get_1", key)
        if (is.null(bufferedImageInfo)) {
            bufferedImageInfo <- BufferedImageInfo.jnew_3(width, height, type)
            JR.send(BufferedImageInfoFactory.jstatic_hashMap(), "jm_put_2", key, bufferedImageInfo)
        }
        return(bufferedImageInfo)
}



