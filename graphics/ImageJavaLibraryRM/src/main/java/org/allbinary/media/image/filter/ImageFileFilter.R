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
# package org.allbinary.media.image.filter

#TWB - replace with file visitor version
ImageFileFilter.jclass <- JR.newClass("ImageFileFilter", function() FileFilter.jclass, function() list(),
    list(), FALSE)
ImageFileFilter.jclinitDone <- FALSE
ImageFileFilter.jclinit <- function() {
    if (!ImageFileFilter.jclinitDone) {
        ImageFileFilter.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ImageFileFilter.jfields <- function(this) {
    invisible(NULL)
}
ImageFileFilter.jinit_0 <- function(this) {
    FileFilter.jinit_0(this)
    ImageFileFilter.jfields(this)
    invisible(this)
}
ImageFileFilter.jnew_0 <- function() { this <- JR.newObject(ImageFileFilter.jclass); ImageFileFilter.jinit_0(this); this }

ImageFileFilter.jvm_accept_1 <- function(this, f) {
        if (JR.send(f, "jm_isDirectory_0")) {
            return(TRUE)
        }
        s <- JR.send(f, "jm_getName_0")
        i <- JR.lastIndexOf(s, utf8ToInt("."))
        if (i > 0 && i < JR.i32(JR.length(s) - 1)) {
            ext <- JR.toLowerCase(JR.substring(s, JR.i32(i + 1)))
            if (JR.stringEquals(ext, "jpg") || JR.stringEquals(ext, "jpeg")) {
                return(TRUE)
            }
        }
        return(FALSE)
}
JR.defineMethod(ImageFileFilter.jclass, "jm_accept_1", ImageFileFilter.jvm_accept_1)

ImageFileFilter.jvm_getDescription_0 <- function(this) {
        return("Accepts .jpg and .jpeg files")
}
JR.defineMethod(ImageFileFilter.jclass, "jm_getDescription_0", ImageFileFilter.jvm_getDescription_0)



