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
# package org.allbinary.image

ImageCacheFactory.jclass <- JR.newClass("ImageCacheFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
ImageCacheFactory.jcell_IMAGE_CACHE <- NULL
ImageCacheFactory.jclinitDone <- FALSE
ImageCacheFactory.jclinit <- function() {
    if (!ImageCacheFactory.jclinitDone) {
        ImageCacheFactory.jclinitDone <<- TRUE
        ImageCacheFactory.jcell_IMAGE_CACHE <<- ImageCache.jnew_0()
    }
    invisible(NULL)
}
ImageCacheFactory.jstatic_IMAGE_CACHE <- function() { ImageCacheFactory.jclinit(); ImageCacheFactory.jcell_IMAGE_CACHE }
ImageCacheFactory.jsetstatic_IMAGE_CACHE <- function(jvalue) { ImageCacheFactory.jclinit(); ImageCacheFactory.jcell_IMAGE_CACHE <<- jvalue; invisible(jvalue) }

ImageCacheFactory.jfields <- function(this) {
    invisible(NULL)
}
ImageCacheFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ImageCacheFactory.jfields(this)
    invisible(this)
}
ImageCacheFactory.jnew_0 <- function() { this <- JR.newObject(ImageCacheFactory.jclass); ImageCacheFactory.jinit_0(this); this }

ImageCacheFactory.jm_getInstance_0 <- function() {
        return(ImageCacheFactory.jstatic_IMAGE_CACHE())
}

ImageCacheFactory.jm_init_0 <- function() {
}



