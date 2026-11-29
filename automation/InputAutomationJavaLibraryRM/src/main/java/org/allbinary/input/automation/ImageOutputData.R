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
# package org.allbinary.input.automation

ImageOutputData.jclass <- JR.newClass("ImageOutputData", function() JObject.jclass, function() list(),
    list(), FALSE)
ImageOutputData.jcell_SAVE_PATH <- NULL
ImageOutputData.jclinitDone <- FALSE
ImageOutputData.jclinit <- function() {
    if (!ImageOutputData.jclinitDone) {
        ImageOutputData.jclinitDone <<- TRUE
        ImageOutputData.jcell_SAVE_PATH <<- JR.toString(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", System.jm_getProperty_1("user.dir")), "jm_appendchar_1", JR.get(FilePathData.jm_getInstance_0(), "SEPARATORCHAR")), "jm_append_1", "saves"), "jm_appendchar_1", JR.get(FilePathData.jm_getInstance_0(), "SEPARATORCHAR")))
    }
    invisible(NULL)
}
ImageOutputData.jstatic_SAVE_PATH <- function() { ImageOutputData.jclinit(); ImageOutputData.jcell_SAVE_PATH }
ImageOutputData.jsetstatic_SAVE_PATH <- function(jvalue) { ImageOutputData.jclinit(); ImageOutputData.jcell_SAVE_PATH <<- jvalue; invisible(jvalue) }

ImageOutputData.jfields <- function(this) {
    invisible(NULL)
}

ImageOutputData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ImageOutputData.jfields(this)
    invisible(this)
}
ImageOutputData.jnew_0 <- function() { this <- JR.newObject(ImageOutputData.jclass); ImageOutputData.jinit_0(this); this }



