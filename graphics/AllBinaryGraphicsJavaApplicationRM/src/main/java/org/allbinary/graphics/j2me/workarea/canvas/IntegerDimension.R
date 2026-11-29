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
# package org.allbinary.graphics.j2me.workarea.canvas

IntegerDimension.jclass <- JR.newClass("IntegerDimension", function() JObject.jclass, function() list(),
    list(width = 0, height = 0), FALSE)
IntegerDimension.jclinitDone <- FALSE
IntegerDimension.jclinit <- function() {
    if (!IntegerDimension.jclinitDone) {
        IntegerDimension.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

IntegerDimension.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

IntegerDimension.jinit_2 <- function(this, width, height) {
    JObject.jinit_0(this)
    IntegerDimension.jfields(this)
        JR.send(this, "jm_setWidth_1", width)
        JR.send(this, "jm_setHeight_1", height)
    invisible(this)
}
IntegerDimension.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(IntegerDimension.jclass); IntegerDimension.jinit_2(this, jp1, jp2); this }

IntegerDimension.jvm_getWidth_0 <- function(this) {
        return(this$width)
}
JR.defineMethod(IntegerDimension.jclass, "jm_getWidth_0", IntegerDimension.jvm_getWidth_0)

IntegerDimension.jvm_setWidth_1 <- function(this, width) {
        this$width <- width
}
JR.defineMethod(IntegerDimension.jclass, "jm_setWidth_1", IntegerDimension.jvm_setWidth_1)

IntegerDimension.jvm_getHeight_0 <- function(this) {
        return(this$height)
}
JR.defineMethod(IntegerDimension.jclass, "jm_getHeight_0", IntegerDimension.jvm_getHeight_0)

IntegerDimension.jvm_setHeight_1 <- function(this, height) {
        this$height <- height
}
JR.defineMethod(IntegerDimension.jclass, "jm_setHeight_1", IntegerDimension.jvm_setHeight_1)



