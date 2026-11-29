# Generated Code Do Not Modify
# package org.allbinary.logic.visual.media

#import com.sun.imageio.plugins.common.ImageUtil;
MediaUtil.jclass <- JR.newClass("MediaUtil", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
MediaUtil.jcell_instance <- NULL
MediaUtil.jclinitDone <- FALSE
MediaUtil.jclinit <- function() {
    if (!MediaUtil.jclinitDone) {
        MediaUtil.jclinitDone <<- TRUE
        MediaUtil.jcell_instance <<- MediaUtil.jnew_0()
    }
    invisible(NULL)
}
MediaUtil.jstatic_instance <- function() { MediaUtil.jclinit(); MediaUtil.jcell_instance }
MediaUtil.jsetstatic_instance <- function(jvalue) { MediaUtil.jclinit(); MediaUtil.jcell_instance <<- jvalue; invisible(jvalue) }

MediaUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

MediaUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    MediaUtil.jfields(this)
    invisible(this)
}
MediaUtil.jnew_0 <- function() { this <- JR.newObject(MediaUtil.jclass); MediaUtil.jinit_0(this); this }

MediaUtil.jm_getInstance_0 <- function() {
        return(MediaUtil.jstatic_instance())
}

MediaUtil.jvm_saveImageFile_6 <- function(this, originalImageFile, newImageFileName, category, mediaData, newWidth, newHeight) {
        if (is.null(originalImageFile) || !JR.send(originalImageFile, "jm_isFile_0")) {
            JR.throw(Exception.jnew_1("Original Image File Does Not Exist."))
        }
        bufferedImage <- ImageIOUtil.jm_read_1(originalImageFile)
        if (is.null(bufferedImage)) {
            JR.throw(Exception.jnew_1("Unable to find ImageReader for this file."))
        }
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            hashMap <- JR.send(this, "jm_getImageBufferPropertyHashMap_1", bufferedImage)
            JR.send(this$logUtil, "jm_putF_3", JR.concat("Image Properties: ", JR.str(JR.toString(hashMap))), this, "saveImageFile()")
        }
        imageFile <- AbFile.jm_createAbFile_1(JR.concat(JR.str(category), JR.str(newImageFileName)))
        JR.send(imageFile, "jm_createNewFile_0")
        imageUtil <- ImageUtil.jm_getInstance_0()
        newBufferedImage <- JR.send(imageUtil, "jm_createBufferedImageForSave_3", bufferedImage, newWidth, newHeight)
        isWritten <- ImageIOUtil.jm_write_3(newBufferedImage, JR.send(mediaData, "jm_getName_0"), imageFile)
        if (!isWritten) {
            JR.throw(Exception.jnew_1("Unable to write."))
        }
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            commonLabels <- CommonLabels.jm_getInstance_0()
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", "Get Path: ")
            JR.send(stringBuffer, "jm_append_1", JR.send(originalImageFile, "jm_getPath_0"))
            JR.send(stringBuffer, "jm_append_1", "\nNewImageFileName: ")
            JR.send(stringBuffer, "jm_append_1", newImageFileName)
            JR.send(stringBuffer, "jm_append_1", "\nCategory: ")
            JR.send(stringBuffer, "jm_append_1", category)
            JR.send(stringBuffer, "jm_append_1", "\nSave File Type: ")
            JR.send(stringBuffer, "jm_append_1", JR.send(mediaData, "jm_getName_0"))
            JR.send(JR.send(stringBuffer, "jm_append_1", "\nNew"), "jm_append_1", JR.get(commonLabels, "WIDTH_LABEL"))
            JR.send(stringBuffer, "jm_appendint_1", newWidth)
            JR.send(JR.send(stringBuffer, "jm_append_1", "\nNew"), "jm_append_1", JR.get(commonLabels, "HEIGHT_LABEL"))
            JR.send(stringBuffer, "jm_appendint_1", newHeight)
            JR.send(stringBuffer, "jm_append_1", "\nFile Length: ")
            JR.send(stringBuffer, "jm_appendlong_1", JR.send(originalImageFile, "jm_length_0"))
            JR.send(stringBuffer, "jm_append_1", "\nNew File Length: ")
            JR.send(stringBuffer, "jm_appendlong_1", JR.send(imageFile, "jm_length_0"))
            JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "saveImageFile()")
        }
}
JR.defineMethod(MediaUtil.jclass, "jm_saveImageFile_6", MediaUtil.jvm_saveImageFile_6)

MediaUtil.jm_getImageBufferPropertyHashMap_1 <- function(bufferedImage) {
        hashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        propertyStringArray <- JR.send(bufferedImage, "jm_getPropertyNames_0")
        if (!is.null(propertyStringArray)) {
            {
                index <- 0
                while (index < JR.alength(propertyStringArray)) {
                propertyObject <- JR.send(bufferedImage, "jm_getProperty_1", JR.aget(propertyStringArray, index))
                JR.send(hashMap, "jm_put_2", JR.aget(propertyStringArray, index), JR.toString(propertyObject))
                    index <- JR.i32(index + 1)
                }
            }
        }
        return(hashMap)
}



