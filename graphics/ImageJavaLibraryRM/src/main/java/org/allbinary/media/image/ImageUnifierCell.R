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
# package org.allbinary.media.image

ImageUnifierCell.jclass <- JR.newClass("ImageUnifierCell", function() JObject.jclass, function() list(),
    list(width = NULL, height = NULL), FALSE)
ImageUnifierCell.jclinitDone <- FALSE
ImageUnifierCell.jclinit <- function() {
    if (!ImageUnifierCell.jclinitDone) {
        ImageUnifierCell.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ImageUnifierCell.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

ImageUnifierCell.jinit_2 <- function(this, width, height) {
    JObject.jinit_0(this)
    ImageUnifierCell.jfields(this)
        JR.send(this, "jm_setWidth_1", width)
        JR.send(this, "jm_setHeight_1", height)
    invisible(this)
}
ImageUnifierCell.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(ImageUnifierCell.jclass); ImageUnifierCell.jinit_2(this, jp1, jp2); this }

ImageUnifierCell.jvm_getWidth_0 <- function(this) {
        return(this$width)
}
JR.defineMethod(ImageUnifierCell.jclass, "jm_getWidth_0", ImageUnifierCell.jvm_getWidth_0)

ImageUnifierCell.jvm_setWidth_1 <- function(this, width) {
        this$width <- width
}
JR.defineMethod(ImageUnifierCell.jclass, "jm_setWidth_1", ImageUnifierCell.jvm_setWidth_1)

ImageUnifierCell.jvm_getHeight_0 <- function(this) {
        return(this$height)
}
JR.defineMethod(ImageUnifierCell.jclass, "jm_getHeight_0", ImageUnifierCell.jvm_getHeight_0)

ImageUnifierCell.jvm_setHeight_1 <- function(this, height) {
        this$height <- height
}
JR.defineMethod(ImageUnifierCell.jclass, "jm_setHeight_1", ImageUnifierCell.jvm_setHeight_1)



