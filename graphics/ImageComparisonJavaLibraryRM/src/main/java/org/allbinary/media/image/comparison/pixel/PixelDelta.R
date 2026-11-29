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

PixelDelta.jclass <- JR.newClass("PixelDelta", function() JObject.jclass, function() list(CacheableInterface.jclass),
    list(point = NULL, colorDelta = NULL, key = NULL), FALSE)
PixelDelta.jclinitDone <- FALSE
PixelDelta.jclinit <- function() {
    if (!PixelDelta.jclinitDone) {
        PixelDelta.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PixelDelta.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

PixelDelta.jinit_2 <- function(this, point, colorDelta) {
    JObject.jinit_0(this)
    PixelDelta.jfields(this)
        JR.send(this, "jm_setPoint_1", point)
        JR.send(this, "jm_setColorDelta_1", colorDelta)
        this$key <- PixelDelta.jm_getKey_2(JR.send(this, "jm_getPoint_0"), JR.send(this, "jm_getColorDelta_0"))
    invisible(this)
}
PixelDelta.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(PixelDelta.jclass); PixelDelta.jinit_2(this, jp1, jp2); this }

PixelDelta.jvm_getKey_0 <- function(this) {
        return(this$key)
}
JR.defineMethod(PixelDelta.jclass, "jm_getKey_0", PixelDelta.jvm_getKey_0)

PixelDelta.jm_getKey_2 <- function(point, colorDelta) {
        return(JR.toString(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_appendint_1", JR.send(TsUtil.jm_getInstance_0(), "jm_hashCode_1", point)), "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "UNDERSCORE")), "jm_append_1", JR.toString(JR.send(colorDelta, "jm_getKey_0")))))
}

PixelDelta.jvm_getPoint_0 <- function(this) {
        return(this$point)
}
JR.defineMethod(PixelDelta.jclass, "jm_getPoint_0", PixelDelta.jvm_getPoint_0)

PixelDelta.jvm_setPoint_1 <- function(this, point) {
        this$point <- point
}
JR.defineMethod(PixelDelta.jclass, "jm_setPoint_1", PixelDelta.jvm_setPoint_1)

PixelDelta.jvm_getColorDelta_0 <- function(this) {
        return(this$colorDelta)
}
JR.defineMethod(PixelDelta.jclass, "jm_getColorDelta_0", PixelDelta.jvm_getColorDelta_0)

PixelDelta.jvm_setColorDelta_1 <- function(this, colorDelta) {
        this$colorDelta <- colorDelta
}
JR.defineMethod(PixelDelta.jclass, "jm_setColorDelta_1", PixelDelta.jvm_setColorDelta_1)

PixelDelta.jvm_toString_0 <- function(this) {
        return(JR.toString(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "PixelDelta: Point: "), "jm_append_1", JR.toString(this$point)), "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "SPACE")), "jm_append_1", JR.toString(this$colorDelta))))
}
JR.defineMethod(PixelDelta.jclass, "jm_toString_0", PixelDelta.jvm_toString_0)



