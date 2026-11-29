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
# package org.allbinary.logic.util.cache

ImageCacheable.jclass <- JR.newClass("ImageCacheable", function() JObject.jclass, function() list(),
    list(name = NULL), FALSE)
ImageCacheable.jclinitDone <- FALSE
ImageCacheable.jclinit <- function() {
    if (!ImageCacheable.jclinitDone) {
        ImageCacheable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ImageCacheable.jfields <- function(this) {
    this$name <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
    invisible(NULL)
}

ImageCacheable.jinit_2 <- function(this, name, anyType) {
    JObject.jinit_0(this)
    ImageCacheable.jfields(this)
    invisible(this)
}
ImageCacheable.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(ImageCacheable.jclass); ImageCacheable.jinit_2(this, jp1, jp2); this }

ImageCacheable.jvm_getKey_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(ImageCacheable.jclass, "jm_getKey_0", ImageCacheable.jvm_getKey_0)

ImageCacheable.jvm_toString_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(ImageCacheable.jclass, "jm_toString_0", ImageCacheable.jvm_toString_0)



