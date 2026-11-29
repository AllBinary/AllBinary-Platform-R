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
    list(logUtil = NULL, commonStrings = NULL, gameFeatureFactory = NULL, features = NULL, openGLFeatureFactory = NULL, openGLUtil = NULL, openGLESImageExclusionUtil = NULL, NO_COPY = NULL, UNABLE = NULL, INFORMATION = NULL, LEADERBOARD = NULL), FALSE)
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
    this$gameFeatureFactory <- GameFeatureFactory.jm_getInstance_0()
    this$features <- Features.jm_getInstance_0()
    this$openGLFeatureFactory <- OpenGLFeatureFactory.jm_getInstance_0()
    this$openGLUtil <- OpenGLUtil.jm_getInstance_0()
    this$openGLESImageExclusionUtil <- OpenGLESImageExclusionUtil.jm_getInstance_0()
    this$NO_COPY <- "SWT should not copy images after initial loading as the alpha is not honored"
    this$UNABLE <- "Unable to scale image without dimensions"
    this$INFORMATION <- "about_"
    this$LEADERBOARD <- "leaderboard"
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
        if (JR.send(this$features, "jm_isFeature_1", JR.get(this$openGLFeatureFactory, "OPENGL"))) {
            image <- originalImage
            image <- SwtOpenGLESImageBridge.jm_addImage_2(this$openGLUtil, image)
            return(image)
        } else {
            return(JR.send(this, "jm_createImage_1", originalImage))
        }
}
JR.defineMethod(ImageCopyUtil.jclass, "jm_createImageForRotation_1", ImageCopyUtil.jvm_createImageForRotation_1)

ImageCopyUtil.jvm_createImage_1 <- function(this, originalImage) {
        if (!JR.send(this$features, "jm_isFeature_1", JR.get(this$gameFeatureFactory, "POST_IMAGE_LOADING_MODIFICATION"))) {
            JR.send(this$logUtil, "jm_putF_3", this$NO_COPY, this, JR.get(this$commonStrings, "CONSTRUCTOR"))
            return(originalImage)
        }
        originalImage2 <- originalImage
        if (JR.send(this$features, "jm_isFeature_1", JR.get(this$openGLFeatureFactory, "OPENGL"))) {
            if (JR.send(originalImage, "jm_getType_0") >= OpenGLESImage.jstatic_TYPE()) {
                openGLESImage <- SwtOpenGLESImageBridge.jm_getOpenGLESImage_1(originalImage)
                originalImage2 <- SwtOpenGLESImageBridge.jm_getBitmapImage_1(openGLESImage)
            }
        }
        image <- NULL
        if (JR.send(originalImage2, "jm_isMutable_0")) {
            originalMutableImage <- originalImage2
            image <- SwtMutableImage.jnew_1(SwtDeviceComponent.jm_createImage_1(JR.send(JR.get(originalMutableImage, "image"), "jm_getImageData_0")))
        } else {
            originalImmutableImage <- originalImage2
            image <- SwtMutableImage.jnew_1(SwtDeviceComponent.jm_createImage_1(JR.send(JR.get(originalImmutableImage, "image"), "jm_getImageData_0")))
        }
        image <- SwtOpenGLESImageBridge.jm_addImage_2(this$openGLUtil, image)
        return(image)
}
JR.defineMethod(ImageCopyUtil.jclass, "jm_createImage_1", ImageCopyUtil.jvm_createImage_1)

ImageCopyUtil.jvm_createImageWH_4 <- function(this, originalImage, width, height, mutable) {
        originalImage2 <- originalImage
        if (!JR.send(this$features, "jm_isFeature_1", JR.get(this$gameFeatureFactory, "POST_IMAGE_LOADING_MODIFICATION"))) {
            JR.send(this$logUtil, "jm_putF_3", this$NO_COPY, this, JR.get(this$commonStrings, "CONSTRUCTOR"))
            return(originalImage)
        }
        if (JR.send(this$features, "jm_isFeature_1", JR.get(this$openGLFeatureFactory, "OPENGL"))) {
            if (SwtOpenGLESImageBridge.jm_isCustomScaling_2(this$openGLESImageExclusionUtil, originalImage)) {
                return(JR.send(this, "jm_createImage2_4", originalImage, width, height, mutable))
            }
            if (JR.send(originalImage, "jm_getType_0") >= OpenGLESImage.jstatic_TYPE()) {
                openGLESImage <- SwtOpenGLESImageBridge.jm_getOpenGLESImage_1(originalImage)
                originalImage2 <- SwtOpenGLESImageBridge.jm_getBitmapImage_1(openGLESImage)
            }
        }
        image <- NULL
        if (JR.send(originalImage2, "jm_isMutable_0") && mutable) {
            originalMutableImage <- originalImage2
            if (!is.null(JR.send(originalMutableImage, "jm_getImage_0"))) {
                imageData2 <- JR.send(JR.get(originalMutableImage, "image"), "jm_getImageData_0")
                imageData <- JR.send(imageData2, "jm_scaledTo_2", width, height)
                image <- SwtMutableImage.jnew_1(SwtDeviceComponent.jm_createImage_1(imageData))
            } else {
                image <- SwtMutableImage.jnew_2(JR.send(originalMutableImage, "jm_getName_0"), PostLoadSwtMutableImageProcessor.jnew_1(originalMutableImage))
            }
        } else {
            originalImmutableImage <- originalImage2
            if (!is.null(JR.send(originalImmutableImage, "jm_getImage_0"))) {
                imageData2 <- JR.send(JR.get(originalImmutableImage, "image"), "jm_getImageData_0")
                if (width > 0 && height > 0) {
                    imageData <- JR.send(imageData2, "jm_scaledTo_2", width, height)
                    image <- SwtImmutableImage.jnew_2(JR.send(originalImage, "jm_getName_0"), SwtDeviceComponent.jm_createImage_1(imageData))
                } else {
                    JR.send(this$logUtil, "jm_putF_3", this$UNABLE, this, JR.get(this$commonStrings, "CONSTRUCTOR"))
                    image <- SwtImmutableImage.jnew_2(JR.send(originalImmutableImage, "jm_getName_0"), PostLoadSwtImmutableImageProcessor.jnew_1(originalImmutableImage))
                }
            } else {
                image <- SwtImmutableImage.jnew_2(JR.send(originalImmutableImage, "jm_getName_0"), PostLoadSwtImmutableImageProcessor.jnew_1(originalImmutableImage))
            }
        }
        image <- SwtOpenGLESImageBridge.jm_addImage_2(this$openGLUtil, image)
        return(image)
}
JR.defineMethod(ImageCopyUtil.jclass, "jm_createImageWH_4", ImageCopyUtil.jvm_createImageWH_4)

ImageCopyUtil.jvm_createImage2_4 <- function(this, originalImage, width, height, mutable) {
        originalImage2 <- originalImage
        if (!JR.send(this$features, "jm_isFeature_1", JR.get(this$gameFeatureFactory, "POST_IMAGE_LOADING_MODIFICATION"))) {
            JR.send(this$logUtil, "jm_putF_3", this$NO_COPY, this, JR.get(this$commonStrings, "CONSTRUCTOR"))
            return(originalImage)
        }
        image <- NULL
        if (JR.send(this$features, "jm_isFeature_1", JR.get(this$openGLFeatureFactory, "OPENGL"))) {
            displayInfoSingleton <- DisplayInfoSingleton.jm_getInstance_0()
            if (JR.send(originalImage, "jm_getType_0") >= OpenGLESImage.jstatic_TYPE()) {
                openGLESImage <- SwtOpenGLESImageBridge.jm_getOpenGLESImage_1(originalImage)
                openGLESImageProperties <- JR.get(openGLESImage, "openGLESImageProperties")
                openGLWidth <- JR.send(JR.get(openGLESImage, "openGLBitmap"), "jm_getWidth_0")
                openGLHeight <- JR.send(JR.get(openGLESImage, "openGLBitmap"), "jm_getHeight_0")
                JR.set(openGLESImageProperties, "scaleX2", ((width) / openGLWidth))
                JR.set(openGLESImageProperties, "scaleX", JR.get(openGLESImageProperties, "scaleX2"))
                JR.set(openGLESImageProperties, "scaleY2", ((height) / openGLHeight))
                JR.set(openGLESImageProperties, "scaleY", JR.get(openGLESImageProperties, "scaleY2"))
                JR.set(openGLESImageProperties, "scaleX", JR.get(openGLESImageProperties, "scaleX") * 0.75)
                JR.set(openGLESImageProperties, "scaleY", JR.get(openGLESImageProperties, "scaleY") * 0.75)
                if (JR.irem(JR.send(originalImage, "jm_getHeight_0"), 2) != 0) {
                    JR.set(openGLESImageProperties, "scaleX2", JR.get(openGLESImageProperties, "scaleX2") + (1.0 / openGLWidth))
                    JR.set(openGLESImageProperties, "scaleY2", JR.get(openGLESImageProperties, "scaleY2") + (1.0 / openGLHeight))
                }
                image <- SwtOpenGLESImageBridge.jm_asImage_1(openGLESImage)
            } else {
                image <- originalImage
                openGLESImage <- SwtOpenGLESImageBridge.jm_getOpenGLESImage_1(SwtOpenGLESImageBridge.jm_addImage_2(this$openGLUtil, image))
                openGLESImageProperties <- JR.get(openGLESImage, "openGLESImageProperties")
                JR.set(openGLESImageProperties, "scaleX2", ((width) / JR.send(openGLESImage, "jm_getWidth_0")))
                JR.set(openGLESImageProperties, "scaleX", JR.get(openGLESImageProperties, "scaleX2"))
                JR.set(openGLESImageProperties, "scaleY2", ((height) / JR.send(openGLESImage, "jm_getHeight_0")))
                JR.set(openGLESImageProperties, "scaleY", JR.get(openGLESImageProperties, "scaleY2"))
                if (JR.send(JR.send(image, "jm_getName_0"), "jm_startsWith_1", this$INFORMATION)) {
                    JR.set(openGLESImage, "openGLESImageTranslate", OpenGLESDeviceImageTranslate.jnew_0())
                    openGLESDeviceImageTranslate <- JR.get(openGLESImage, "openGLESImageTranslate")
                    JR.set(openGLESDeviceImageTranslate, "translateX", JR.send(displayInfoSingleton, "jm_getLastWidth_0") / 1.4 / JR.get(openGLESImageProperties, "scaleX"))
                    JR.set(openGLESDeviceImageTranslate, "translateY", (JR.idiv(JR.send(displayInfoSingleton, "jm_getLastHeight_0"), 4)) / JR.get(openGLESImageProperties, "scaleY"))
                    JR.set(openGLESImageProperties, "scaleX", JR.get(openGLESImageProperties, "scaleX") * 0.25)
                    JR.set(openGLESImageProperties, "scaleY", JR.get(openGLESImageProperties, "scaleY") * 0.25)
                } else {
                    JR.set(openGLESImageProperties, "scaleX", JR.get(openGLESImageProperties, "scaleX") * 0.75)
                    JR.set(openGLESImageProperties, "scaleY", JR.get(openGLESImageProperties, "scaleY") * 0.75)
                    if (JR.send(JR.send(image, "jm_getName_0"), "jm_startsWith_1", this$LEADERBOARD)) {
                        JR.set(openGLESImage, "openGLESImageTranslate", OpenGLESDeviceImageTranslate.jnew_0())
                        openGLESDeviceImageTranslate <- JR.get(openGLESImage, "openGLESImageTranslate")
                        JR.set(openGLESDeviceImageTranslate, "translateX", (JR.idiv(JR.i32(-JR.send(displayInfoSingleton, "jm_getLastWidth_0")), 40)) / JR.get(openGLESImageProperties, "scaleX"))
                    }
                    if (JR.send(JR.send(image, "jm_getName_0"), "jm_startsWith_1", this$LEADERBOARD)) {
                        invisible(NULL)
                    } else {
                        JR.set(openGLESImageProperties, "scaleX", 1.0)
                        JR.set(openGLESImageProperties, "scaleY", 1.0)
                    }
                }
                image <- SwtOpenGLESImageBridge.jm_asImage_1(openGLESImage)
            }
        } else {
            if (JR.send(originalImage2, "jm_isMutable_0") && mutable) {
                originalMutableImage <- originalImage2
                if (!is.null(JR.send(originalMutableImage, "jm_getImage_0"))) {
                    imageData2 <- JR.send(JR.get(originalMutableImage, "image"), "jm_getImageData_0")
                    imageData <- JR.send(imageData2, "jm_scaledTo_2", width, height)
                    image <- SwtMutableImage.jnew_1(SwtDeviceComponent.jm_createImage_1(imageData))
                } else {
                    image <- SwtMutableImage.jnew_2(JR.send(originalMutableImage, "jm_getName_0"), PostLoadSwtMutableImageProcessor.jnew_1(originalMutableImage))
                }
            } else {
                originalImmutableImage <- originalImage2
                if (!is.null(JR.send(originalImmutableImage, "jm_getImage_0"))) {
                    imageData2 <- JR.send(JR.get(originalImmutableImage, "image"), "jm_getImageData_0")
                    imageData <- JR.send(imageData2, "jm_scaledTo_2", width, height)
                    image <- SwtImmutableImage.jnew_2(JR.send(originalImage, "jm_getName_0"), SwtDeviceComponent.jm_createImage_1(imageData))
                } else {
                    image <- SwtImmutableImage.jnew_2(JR.send(originalImmutableImage, "jm_getName_0"), PostLoadSwtImmutableImageProcessor.jnew_1(originalImmutableImage))
                }
            }
            image <- SwtOpenGLESImageBridge.jm_addImage_2(this$openGLUtil, image)
        }
        return(image)
}
JR.defineMethod(ImageCopyUtil.jclass, "jm_createImage2_4", ImageCopyUtil.jvm_createImage2_4)

ImageCopyUtil.jvm_createImageScale_3 <- function(this, originalImage, canvasScale, resize) {
        if (!JR.send(this$features, "jm_isFeature_1", JR.get(this$gameFeatureFactory, "POST_IMAGE_LOADING_MODIFICATION"))) {
            JR.send(this$logUtil, "jm_putF_3", this$NO_COPY, this, JR.get(this$commonStrings, "CONSTRUCTOR"))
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
        image <- JR.send(this, "jm_createImageWH_4", originalImage, newWidth, newHeight, TRUE)
        if (JR.send(image, "jm_isMutable_0")) {
            originalImageData <- JR.send((JR.send(originalImage, "jm_getImage_0")), "jm_getImageData_0")
            mutableImage2 <- image
            halfWidthDelta <- JR.idiv((JR.i32(newWidth - JR.send(originalImage, "jm_getWidth_0"))), 2)
            halfHeightDelta <- JR.idiv((JR.i32(newHeight - JR.send(originalImage, "jm_getHeight_0"))), 2)
            originalPixelArray <- JR.newArray(0, JR.imul(JR.send(originalImage, "jm_getWidth_0"), JR.send(originalImage, "jm_getHeight_0")))
            newPixelArray <- JR.newArray(0, JR.imul(JR.send(image, "jm_getWidth_0"), JR.send(image, "jm_getHeight_0")))
            width <- JR.send(originalImage, "jm_getWidth_0")
            height <- JR.send(originalImage, "jm_getHeight_0")
            {
                i <- 0
                while (i < height) {
                JR.send(originalImageData, "jm_getPixels_5", 0, i, width, originalPixelArray, (JR.imul(i, width)))
                    i <- JR.i32(i + 1)
                }
            }
            {
                index <- halfWidthDelta
                while (index < width) {
                {
                    index2 <- halfHeightDelta
                    while (index2 < height) {
                    JR.aset(newPixelArray, JR.i32(index + (JR.imul(index2, width))), JR.aget(originalPixelArray, JR.i32((JR.i32(index - halfWidthDelta)) + (JR.imul((JR.i32(index2 - halfHeightDelta)), width)))))
                        index2 <- JR.i32(index2 + 1)
                    }
                }
                    index <- JR.i32(index + 1)
                }
            }
            JR.send(JR.send((JR.send(mutableImage2, "jm_getImage_0")), "jm_getImageData_0"), "jm_setPixels_5", 0, 0, JR.send(image, "jm_getWidth_0"), newPixelArray, 0)
            return(image)
        } else {
            originalImmutableImage <- image
            originalImageData <- JR.send((JR.send(originalImage, "jm_getImage_0")), "jm_getImageData_0")
            halfWidthDelta <- JR.idiv((JR.i32(newWidth - JR.send(originalImage, "jm_getWidth_0"))), 2)
            halfHeightDelta <- JR.idiv((JR.i32(newHeight - JR.send(originalImage, "jm_getHeight_0"))), 2)
            originalPixelArray <- JR.newArray(0, JR.imul(JR.send(originalImage, "jm_getWidth_0"), JR.send(originalImage, "jm_getHeight_0")))
            newPixelArray <- JR.newArray(0, JR.imul(JR.send(image, "jm_getWidth_0"), JR.send(image, "jm_getHeight_0")))
            width <- JR.send(originalImage, "jm_getWidth_0")
            height <- JR.send(originalImage, "jm_getHeight_0")
            {
                i <- 0
                while (i < height) {
                JR.send(originalImageData, "jm_getPixels_5", 0, i, width, originalPixelArray, (JR.imul(i, width)))
                    i <- JR.i32(i + 1)
                }
            }
            {
                index <- halfWidthDelta
                while (index < width) {
                {
                    index2 <- halfHeightDelta
                    while (index2 < height) {
                    JR.aset(newPixelArray, JR.i32(index + (JR.imul(index2, width))), JR.aget(originalPixelArray, JR.i32((JR.i32(index - halfWidthDelta)) + (JR.imul((JR.i32(index2 - halfHeightDelta)), width)))))
                        index2 <- JR.i32(index2 + 1)
                    }
                }
                    index <- JR.i32(index + 1)
                }
            }
            JR.send(JR.send((JR.send(originalImmutableImage, "jm_getImage_0")), "jm_getImageData_0"), "jm_setPixels_5", 0, 0, JR.send(image, "jm_getWidth_0"), newPixelArray, 0)
            return(image)
        }
}
JR.defineMethod(ImageCopyUtil.jclass, "jm_createImageScale_3", ImageCopyUtil.jvm_createImageScale_3)



