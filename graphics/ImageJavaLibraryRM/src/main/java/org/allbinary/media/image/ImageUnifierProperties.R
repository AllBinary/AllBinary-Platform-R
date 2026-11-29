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

ImageUnifierProperties.jclass <- JR.newClass("ImageUnifierProperties", function() JObject.jclass, function() list(),
    list(rows = NULL, columns = NULL, imageUnifierCell = NULL), FALSE)
ImageUnifierProperties.jclinitDone <- FALSE
ImageUnifierProperties.jclinit <- function() {
    if (!ImageUnifierProperties.jclinitDone) {
        ImageUnifierProperties.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ImageUnifierProperties.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

ImageUnifierProperties.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ImageUnifierProperties.jfields(this)
    invisible(this)
}
ImageUnifierProperties.jnew_0 <- function() { this <- JR.newObject(ImageUnifierProperties.jclass); ImageUnifierProperties.jinit_0(this); this }

ImageUnifierProperties.jvm_getWidth_0 <- function(this) {
        return(JR.imul(JR.send(JR.send(this, "jm_getColumns_0"), "jm_intValue_0"), JR.send(JR.send(JR.send(this, "jm_getImageUnifierCell_0"), "jm_getWidth_0"), "jm_intValue_0")))
}
JR.defineMethod(ImageUnifierProperties.jclass, "jm_getWidth_0", ImageUnifierProperties.jvm_getWidth_0)

ImageUnifierProperties.jvm_getHeight_0 <- function(this) {
        return(JR.imul(JR.send(JR.send(this, "jm_getRows_0"), "jm_intValue_0"), JR.send(JR.send(JR.send(this, "jm_getImageUnifierCell_0"), "jm_getHeight_0"), "jm_intValue_0")))
}
JR.defineMethod(ImageUnifierProperties.jclass, "jm_getHeight_0", ImageUnifierProperties.jvm_getHeight_0)

ImageUnifierProperties.jvm_getRows_0 <- function(this) {
        return(this$rows)
}
JR.defineMethod(ImageUnifierProperties.jclass, "jm_getRows_0", ImageUnifierProperties.jvm_getRows_0)

ImageUnifierProperties.jvm_setRows_1 <- function(this, rows) {
        this$rows <- rows
}
JR.defineMethod(ImageUnifierProperties.jclass, "jm_setRows_1", ImageUnifierProperties.jvm_setRows_1)

ImageUnifierProperties.jvm_getColumns_0 <- function(this) {
        return(this$columns)
}
JR.defineMethod(ImageUnifierProperties.jclass, "jm_getColumns_0", ImageUnifierProperties.jvm_getColumns_0)

ImageUnifierProperties.jvm_setColumns_1 <- function(this, columns) {
        this$columns <- columns
}
JR.defineMethod(ImageUnifierProperties.jclass, "jm_setColumns_1", ImageUnifierProperties.jvm_setColumns_1)

ImageUnifierProperties.jvm_getImageUnifierCell_0 <- function(this) {
        return(this$imageUnifierCell)
}
JR.defineMethod(ImageUnifierProperties.jclass, "jm_getImageUnifierCell_0", ImageUnifierProperties.jvm_getImageUnifierCell_0)

ImageUnifierProperties.jvm_setImageUnifierCell_1 <- function(this, imageUnifierCell) {
        this$imageUnifierCell <- imageUnifierCell
}
JR.defineMethod(ImageUnifierProperties.jclass, "jm_setImageUnifierCell_1", ImageUnifierProperties.jvm_setImageUnifierCell_1)



