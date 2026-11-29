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
# package org.allbinary.emulator.device

TrueTypeFontUtil.jclass <- JR.newClass("TrueTypeFontUtil", function() TrueTypeFontUtilBase.jclass, function() list(),
    list(fontImage = NULL), FALSE)
TrueTypeFontUtil.jcell_instance <- NULL
TrueTypeFontUtil.jclinitDone <- FALSE
TrueTypeFontUtil.jclinit <- function() {
    if (!TrueTypeFontUtil.jclinitDone) {
        TrueTypeFontUtil.jclinitDone <<- TRUE
        TrueTypeFontUtil.jcell_instance <<- TrueTypeFontUtil.jnew_0()
    }
    invisible(NULL)
}
TrueTypeFontUtil.jstatic_instance <- function() { TrueTypeFontUtil.jclinit(); TrueTypeFontUtil.jcell_instance }
TrueTypeFontUtil.jsetstatic_instance <- function(jvalue) { TrueTypeFontUtil.jclinit(); TrueTypeFontUtil.jcell_instance <<- jvalue; invisible(jvalue) }

TrueTypeFontUtil.jfields <- function(this) {
    this$fontImage <- OpenGLESImage.jstatic_NULL_OPENGL_IMAGE()
    invisible(NULL)
}

TrueTypeFontUtil.jinit_0 <- function(this) {
        TrueTypeFontUtilBase.jinit_1(this, 1)
        TrueTypeFontUtil.jfields(this)
    invisible(this)
}
TrueTypeFontUtil.jnew_0 <- function() { this <- JR.newObject(TrueTypeFontUtil.jclass); TrueTypeFontUtil.jinit_0(this); this }

TrueTypeFontUtil.jm_getInstance_0 <- function() {
        return(TrueTypeFontUtil.jstatic_instance())
}

TrueTypeFontUtil.jvm_getAsTextureSize_1 <- function(this, textureSize) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(TrueTypeFontUtil.jclass, "jm_getAsTextureSize_1", TrueTypeFontUtil.jvm_getAsTextureSize_1)

TrueTypeFontUtil.jvm_getCellSize_1 <- function(this, cellSize) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(TrueTypeFontUtil.jclass, "jm_getCellSize_1", TrueTypeFontUtil.jvm_getCellSize_1)

TrueTypeFontUtil.jvm_getFontBitmap_4 <- function(this, filename, fontSize, cellSize, basicColor) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(TrueTypeFontUtil.jclass, "jm_getFontBitmap_4", TrueTypeFontUtil.jvm_getFontBitmap_4)

TrueTypeFontUtil.jvm_saveFontAtlasAsFile_0 <- function(this) {
}
JR.defineMethod(TrueTypeFontUtil.jclass, "jm_saveFontAtlasAsFile_0", TrueTypeFontUtil.jvm_saveFontAtlasAsFile_0)

TrueTypeFontUtil.jvm_getFontBitmapGL_4 <- function(this, gl, filename, cellSize, basicColor) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(TrueTypeFontUtil.jclass, "jm_getFontBitmapGL_4", TrueTypeFontUtil.jvm_getFontBitmapGL_4)

TrueTypeFontUtil.jvm_getFontWidths_2 <- function(this, filename, fontSize) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(TrueTypeFontUtil.jclass, "jm_getFontWidths_2", TrueTypeFontUtil.jvm_getFontWidths_2)



