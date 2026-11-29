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

BufferedImageInfo.jclass <- JR.newClass("BufferedImageInfo", function() JObject.jclass, function() list(),
    list(width = 0, height = 0, type = 0), FALSE)
BufferedImageInfo.jclinitDone <- FALSE
BufferedImageInfo.jclinit <- function() {
    if (!BufferedImageInfo.jclinitDone) {
        BufferedImageInfo.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BufferedImageInfo.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

BufferedImageInfo.jinit_3 <- function(this, width, height, type) {
    JObject.jinit_0(this)
    BufferedImageInfo.jfields(this)
        this$width <- width
        this$height <- height
        this$type <- type
    invisible(this)
}
BufferedImageInfo.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(BufferedImageInfo.jclass); BufferedImageInfo.jinit_3(this, jp1, jp2, jp3); this }

BufferedImageInfo.jvm_getWidth_0 <- function(this) {
        return(this$width)
}
JR.defineMethod(BufferedImageInfo.jclass, "jm_getWidth_0", BufferedImageInfo.jvm_getWidth_0)

BufferedImageInfo.jvm_setWidth_1 <- function(this, width) {
        this$width <- width
}
JR.defineMethod(BufferedImageInfo.jclass, "jm_setWidth_1", BufferedImageInfo.jvm_setWidth_1)

BufferedImageInfo.jvm_getHeight_0 <- function(this) {
        return(this$height)
}
JR.defineMethod(BufferedImageInfo.jclass, "jm_getHeight_0", BufferedImageInfo.jvm_getHeight_0)

BufferedImageInfo.jvm_setHeight_1 <- function(this, height) {
        this$height <- height
}
JR.defineMethod(BufferedImageInfo.jclass, "jm_setHeight_1", BufferedImageInfo.jvm_setHeight_1)

BufferedImageInfo.jvm_getType_0 <- function(this) {
        return(this$type)
}
JR.defineMethod(BufferedImageInfo.jclass, "jm_getType_0", BufferedImageInfo.jvm_getType_0)

BufferedImageInfo.jvm_setType_1 <- function(this, type) {
        this$type <- type
}
JR.defineMethod(BufferedImageInfo.jclass, "jm_setType_1", BufferedImageInfo.jvm_setType_1)

BufferedImageInfo.jvm_toString_0 <- function(this) {
        commonLabels <- CommonLabels.jm_getInstance_0()
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", "BufferedImageInfo -")
        JR.send(stringBuffer, "jm_append_1", JR.get(commonLabels, "WIDTH_LABEL"))
        JR.send(stringBuffer, "jm_appendint_1", JR.send(this, "jm_getWidth_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(commonLabels, "HEIGHT_LABEL"))
        JR.send(stringBuffer, "jm_appendint_1", JR.send(this, "jm_getHeight_0"))
        JR.send(stringBuffer, "jm_append_1", " Type: ")
        JR.send(stringBuffer, "jm_appendint_1", JR.send(this, "jm_getType_0"))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(BufferedImageInfo.jclass, "jm_toString_0", BufferedImageInfo.jvm_toString_0)



