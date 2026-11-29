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

ImageCopyUtil.jclass <- JR.newClass("ImageCopyUtil", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, imageCreationUtil = NULL, anchor = 0, gameFeatureFactory = NULL, features = NULL, NO_COPY = NULL), FALSE)
ImageCopyUtil.jcell_instance <- NULL
ImageCopyUtil.jclinitDone <- FALSE
ImageCopyUtil.jclinit <- function() {
    if (!ImageCopyUtil.jclinitDone) {
        ImageCopyUtil.jclinitDone <<- TRUE
        ImageCopyUtil.jcell_instance <<- ImageCopyUtil.jnew_0()
    }
    invisible(NULL)
}
ImageCopyUtil.jstatic_instance <- function() { ImageCopyUtil.jclinit(); ImageCopyUtil.jcell_instance }
ImageCopyUtil.jsetstatic_instance <- function(jvalue) { ImageCopyUtil.jclinit(); ImageCopyUtil.jcell_instance <<- jvalue; invisible(jvalue) }

ImageCopyUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$imageCreationUtil <- ImageCreationUtil.jm_getInstance_0()
    this$anchor <- Anchor.jstatic_TOP_LEFT()
    this$gameFeatureFactory <- GameFeatureFactory.jm_getInstance_0()
    this$features <- Features.jm_getInstance_0()
    this$NO_COPY <- "J2ME does not need to copy images after initial loading"
    invisible(NULL)
}

ImageCopyUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ImageCopyUtil.jfields(this)
    invisible(this)
}
ImageCopyUtil.jnew_0 <- function() { this <- JR.newObject(ImageCopyUtil.jclass); ImageCopyUtil.jinit_0(this); this }

ImageCopyUtil.jm_getInstance_0 <- function() {
        return(ImageCopyUtil.jstatic_instance())
}

ImageCopyUtil.jvm_createImageForRotation_1 <- function(this, originalImage) {
        return(JR.send(this, "jm_createImage_1", originalImage))
}
JR.defineMethod(ImageCopyUtil.jclass, "jm_createImageForRotation_1", ImageCopyUtil.jvm_createImageForRotation_1)

ImageCopyUtil.jvm_createImage_1 <- function(this, originalImage) {
        if (!JR.send(this$features, "jm_isFeature_1", JR.get(this$gameFeatureFactory, "POST_IMAGE_LOADING_MODIFICATION"))) {
            JR.send(this$logUtil, "jm_put_4", this$NO_COPY, this, JR.get(this$commonStrings, "CONSTRUCTOR"), Exception.jnew_0())
            return(originalImage)
        }
        image <- JR.send(this$imageCreationUtil, "jm_createImageWH_2", JR.send(originalImage, "jm_getWidth_0"), JR.send(originalImage, "jm_getHeight_0"))
        if (JR.send(image, "jm_isMutable_0")) {
            JR.send(JR.send(image, "jm_getGraphics_0"), "jm_drawImage_4", originalImage, 0, 0, this$anchor)
            return(image)
        } else {
            JR.throw(Exception.jnew_1("Not Mutable"))
        }
}
JR.defineMethod(ImageCopyUtil.jclass, "jm_createImage_1", ImageCopyUtil.jvm_createImage_1)

ImageCopyUtil.jvm_createImageScale_3 <- function(this, originalImage, canvasScale, resize) {
        if (!JR.send(this$features, "jm_isFeature_1", JR.get(this$gameFeatureFactory, "POST_IMAGE_LOADING_MODIFICATION"))) {
            JR.send(this$logUtil, "jm_put_4", this$NO_COPY, this, JR.get(this$commonStrings, "CONSTRUCTOR"), Exception.jnew_0())
            return(originalImage)
        }
        newWidth <- JR.d2i((JR.send(originalImage, "jm_getWidth_0") * canvasScale))
        newHeight <- JR.d2i((JR.send(originalImage, "jm_getHeight_0") * canvasScale))
        if (resize) {
            if (newWidth < newHeight) {
                newWidth <- newHeight
            }
            if (newHeight < newWidth) {
                newHeight <- newWidth
            }
        }
        image <- JR.send(this$imageCreationUtil, "jm_createImageWH_2", newWidth, newHeight)
        if (JR.send(image, "jm_isMutable_0")) {
            halfWidthDelta <- JR.idiv((JR.i32(newWidth - JR.send(originalImage, "jm_getWidth_0"))), 2)
            halfHeightDelta <- JR.idiv((JR.i32(newHeight - JR.send(originalImage, "jm_getHeight_0"))), 2)
            graphics <- JR.send(image, "jm_getGraphics_0")
            JR.send(graphics, "jm_drawImage_4", originalImage, halfWidthDelta, halfHeightDelta, this$anchor)
            return(image)
        } else {
            JR.throw(Exception.jnew_1("Not Mutable"))
        }
}
JR.defineMethod(ImageCopyUtil.jclass, "jm_createImageScale_3", ImageCopyUtil.jvm_createImageScale_3)



