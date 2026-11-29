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
# package org.allbinary.image.gui

ImageIconUnique.jclass <- JR.newClass("ImageIconUnique", function() ImageIcon.jclass, function() list(),
    list(id = 0), FALSE)
ImageIconUnique.jclinitDone <- FALSE
ImageIconUnique.jclinit <- function() {
    if (!ImageIconUnique.jclinitDone) {
        ImageIconUnique.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ImageIconUnique.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

ImageIconUnique.jinit_2 <- function(this, bufferedImage, index) {
        ImageIcon.jinit_1(this, bufferedImage)
        ImageIconUnique.jfields(this)
        JR.send(this, "jm_setId_1", index)
    invisible(this)
}
ImageIconUnique.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(ImageIconUnique.jclass); ImageIconUnique.jinit_2(this, jp1, jp2); this }

ImageIconUnique.jvm_getId_0 <- function(this) {
        return(this$id)
}
JR.defineMethod(ImageIconUnique.jclass, "jm_getId_0", ImageIconUnique.jvm_getId_0)

ImageIconUnique.jvm_setId_1 <- function(this, id) {
        this$id <- id
}
JR.defineMethod(ImageIconUnique.jclass, "jm_setId_1", ImageIconUnique.jvm_setId_1)



