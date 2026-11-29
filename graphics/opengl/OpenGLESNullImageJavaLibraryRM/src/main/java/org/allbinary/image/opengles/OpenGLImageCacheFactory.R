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
# package org.allbinary.image.opengles

#OpenGLESNullImageJavaLibrary
OpenGLImageCacheFactory.jclass <- JR.newClass("OpenGLImageCacheFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
OpenGLImageCacheFactory.jcell_IMAGE_CACHE <- NULL
OpenGLImageCacheFactory.jclinitDone <- FALSE
OpenGLImageCacheFactory.jclinit <- function() {
    if (!OpenGLImageCacheFactory.jclinitDone) {
        OpenGLImageCacheFactory.jclinitDone <<- TRUE
        OpenGLImageCacheFactory.jcell_IMAGE_CACHE <<- ImageCache.jstatic_NULL_IMAGE_CACHE()
    }
    invisible(NULL)
}
OpenGLImageCacheFactory.jstatic_IMAGE_CACHE <- function() { OpenGLImageCacheFactory.jclinit(); OpenGLImageCacheFactory.jcell_IMAGE_CACHE }
OpenGLImageCacheFactory.jsetstatic_IMAGE_CACHE <- function(jvalue) { OpenGLImageCacheFactory.jclinit(); OpenGLImageCacheFactory.jcell_IMAGE_CACHE <<- jvalue; invisible(jvalue) }

OpenGLImageCacheFactory.jfields <- function(this) {
    invisible(NULL)
}
OpenGLImageCacheFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    OpenGLImageCacheFactory.jfields(this)
    invisible(this)
}
OpenGLImageCacheFactory.jnew_0 <- function() { this <- JR.newObject(OpenGLImageCacheFactory.jclass); OpenGLImageCacheFactory.jinit_0(this); this }

OpenGLImageCacheFactory.jm_getInstance_0 <- function() {
        return(OpenGLImageCacheFactory.jstatic_IMAGE_CACHE())
}

OpenGLImageCacheFactory.jm_init_0 <- function() {
        if (is.null(OpenGLImageCacheFactory.jstatic_IMAGE_CACHE())) {
            invisible(NULL)
        }
}



