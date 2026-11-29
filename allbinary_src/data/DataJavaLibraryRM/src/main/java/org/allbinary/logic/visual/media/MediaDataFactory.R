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
# package org.allbinary.logic.visual.media

MediaDataFactory.jclass <- JR.newClass("MediaDataFactory", function() JObject.jclass, function() list(),
    list(AVI = NULL, BMP = NULL, CEL = NULL, FITS = NULL, FLI = NULL, GBR = NULL, GIF = NULL, GIH = NULL, JPG = NULL, PIX = NULL, PNG = NULL, PNM = NULL, PSD = NULL, PSP = NULL, PS = NULL, SGI = NULL, SWF = NULL, TGA = NULL, TIFF = NULL, WMF = NULL), FALSE)
MediaDataFactory.jcell_instance <- NULL
MediaDataFactory.jclinitDone <- FALSE
MediaDataFactory.jclinit <- function() {
    if (!MediaDataFactory.jclinitDone) {
        MediaDataFactory.jclinitDone <<- TRUE
        MediaDataFactory.jcell_instance <<- MediaDataFactory.jnew_0()
    }
    invisible(NULL)
}
MediaDataFactory.jstatic_instance <- function() { MediaDataFactory.jclinit(); MediaDataFactory.jcell_instance }
MediaDataFactory.jsetstatic_instance <- function(jvalue) { MediaDataFactory.jclinit(); MediaDataFactory.jcell_instance <<- jvalue; invisible(jvalue) }

MediaDataFactory.jfields <- function(this) {
    this$AVI <- MediaData.jnew_1("avi")
    this$BMP <- MediaData.jnew_1("bmp")
    this$CEL <- MediaData.jnew_1("cel")
    this$FITS <- MediaData.jnew_1("fits")
    this$FLI <- MediaData.jnew_1("fli")
    this$GBR <- MediaData.jnew_1("gbr")
    this$GIF <- MediaData.jnew_1("gif")
    this$GIH <- MediaData.jnew_1("gih")
    this$JPG <- MediaData.jnew_1("jpg")
    this$PIX <- MediaData.jnew_1("pix")
    this$PNG <- MediaData.jnew_1("png")
    this$PNM <- MediaData.jnew_1("pnm")
    this$PSD <- MediaData.jnew_1("psd")
    this$PSP <- MediaData.jnew_1("psp")
    this$PS <- MediaData.jnew_1("ps")
    this$SGI <- MediaData.jnew_1("SGI")
    this$SWF <- MediaData.jnew_1("swf")
    this$TGA <- MediaData.jnew_1("tga")
    this$TIFF <- MediaData.jnew_1("tiff")
    this$WMF <- MediaData.jnew_1("wmf")
    invisible(NULL)
}
MediaDataFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    MediaDataFactory.jfields(this)
    invisible(this)
}
MediaDataFactory.jnew_0 <- function() { this <- JR.newObject(MediaDataFactory.jclass); MediaDataFactory.jinit_0(this); this }

MediaDataFactory.jm_getInstance_0 <- function() {
        return(MediaDataFactory.jstatic_instance())
}



