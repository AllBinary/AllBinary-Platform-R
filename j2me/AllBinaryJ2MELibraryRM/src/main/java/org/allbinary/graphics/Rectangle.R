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
# package org.allbinary.graphics

Rectangle.jclass <- JR.newClass("Rectangle", function() JObject.jclass, function() list(),
    list(point = NULL, width = 0, height = 0), FALSE)
Rectangle.jclinitDone <- FALSE
Rectangle.jclinit <- function() {
    if (!Rectangle.jclinitDone) {
        Rectangle.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

Rectangle.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

Rectangle.jinit_3 <- function(this, point, width, height) {
    JObject.jinit_0(this)
    Rectangle.jfields(this)
        this$point <- point
        this$width <- width
        this$height <- height
    invisible(this)
}
Rectangle.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(Rectangle.jclass); Rectangle.jinit_3(this, jp1, jp2, jp3); this }

Rectangle.jvm_getPoint_0 <- function(this) {
        return(this$point)
}
JR.defineMethod(Rectangle.jclass, "jm_getPoint_0", Rectangle.jvm_getPoint_0)

Rectangle.jvm_setPoint_1 <- function(this, point) {
        this$point <- point
}
JR.defineMethod(Rectangle.jclass, "jm_setPoint_1", Rectangle.jvm_setPoint_1)

Rectangle.jvm_getMaxX_0 <- function(this) {
        return(JR.i32(JR.send(this$point, "jm_getX_0") + this$width))
}
JR.defineMethod(Rectangle.jclass, "jm_getMaxX_0", Rectangle.jvm_getMaxX_0)

Rectangle.jvm_getMaxY_0 <- function(this) {
        return(JR.i32(JR.send(this$point, "jm_getY_0") + this$height))
}
JR.defineMethod(Rectangle.jclass, "jm_getMaxY_0", Rectangle.jvm_getMaxY_0)

Rectangle.jvm_getWidth_0 <- function(this) {
        return(this$width)
}
JR.defineMethod(Rectangle.jclass, "jm_getWidth_0", Rectangle.jvm_getWidth_0)

Rectangle.jvm_setWidth_1 <- function(this, width) {
        this$width <- width
}
JR.defineMethod(Rectangle.jclass, "jm_setWidth_1", Rectangle.jvm_setWidth_1)

Rectangle.jvm_getHeight_0 <- function(this) {
        return(this$height)
}
JR.defineMethod(Rectangle.jclass, "jm_getHeight_0", Rectangle.jvm_getHeight_0)

Rectangle.jvm_setHeight_1 <- function(this, height) {
        this$height <- height
}
JR.defineMethod(Rectangle.jclass, "jm_setHeight_1", Rectangle.jvm_setHeight_1)

Rectangle.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.toString(JR.send(this, "jm_getPoint_0")))
        JR.send(stringBuffer, "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "SPACE"))
        JR.send(stringBuffer, "jm_append_1", JR.get(CommonLabels.jm_getInstance_0(), "WIDTH_LABEL"))
        JR.send(stringBuffer, "jm_appendint_1", JR.send(this, "jm_getWidth_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "SPACE"))
        JR.send(stringBuffer, "jm_append_1", JR.get(CommonLabels.jm_getInstance_0(), "HEIGHT_LABEL"))
        JR.send(stringBuffer, "jm_appendint_1", JR.send(this, "jm_getHeight_0"))
        JR.send(stringBuffer, "jm_append_1", " MaxX: ")
        JR.send(stringBuffer, "jm_appendint_1", JR.send(this, "jm_getMaxX_0"))
        JR.send(stringBuffer, "jm_append_1", " MaxY: ")
        JR.send(stringBuffer, "jm_appendint_1", JR.send(this, "jm_getMaxY_0"))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(Rectangle.jclass, "jm_toString_0", Rectangle.jvm_toString_0)



