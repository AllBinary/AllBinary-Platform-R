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

ColorCacheable.jclass <- JR.newClass("ColorCacheable", function() JObject.jclass, function() list(CacheableInterface.jclass),
    list(key = NULL, color = NULL), FALSE)
ColorCacheable.jclinitDone <- FALSE
ColorCacheable.jclinit <- function() {
    if (!ColorCacheable.jclinitDone) {
        ColorCacheable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ColorCacheable.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

ColorCacheable.jinit_1 <- function(this, key) {
    JObject.jinit_0(this)
    ColorCacheable.jfields(this)
        this$key <- key
        this$color <- Color.jnew_1(JR.send((key), "jm_intValue_0"))
    invisible(this)
}
ColorCacheable.jnew_1 <- function(jp1) { this <- JR.newObject(ColorCacheable.jclass); ColorCacheable.jinit_1(this, jp1); this }

ColorCacheable.jvm_getKey_0 <- function(this) {
        return(this$key)
}
JR.defineMethod(ColorCacheable.jclass, "jm_getKey_0", ColorCacheable.jvm_getKey_0)

ColorCacheable.jvm_getColor_0 <- function(this) {
        return(this$color)
}
JR.defineMethod(ColorCacheable.jclass, "jm_getColor_0", ColorCacheable.jvm_getColor_0)

ColorCacheable.jvm_setColor_1 <- function(this, color) {
        this$color <- color
}
JR.defineMethod(ColorCacheable.jclass, "jm_setColor_1", ColorCacheable.jvm_setColor_1)



