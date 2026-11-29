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
# package views.admin.inventory

InventoryUploadMediaUtil.jclass <- JR.newClass("InventoryUploadMediaUtil", function() JObject.jclass, function() list(),
    list(logUtil = NULL, mediaUtil = NULL, LARGEWIDTH = 0, LARGEHEIGHT = 0, MEDIUMWIDTH = 0, MEDIUMHEIGHT = 0, SMALLWIDTH = 0, SMALLHEIGHT = 0, SMALL = NULL, MEDIUM = NULL, LARGE = NULL, storeFrontInterface = NULL, itemInterface = NULL), FALSE)
InventoryUploadMediaUtil.jclinitDone <- FALSE
InventoryUploadMediaUtil.jclinit <- function() {
    if (!InventoryUploadMediaUtil.jclinitDone) {
        InventoryUploadMediaUtil.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

InventoryUploadMediaUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$mediaUtil <- MediaUtil.jm_getInstance_0()
    this$LARGEWIDTH <- 1024
    this$LARGEHEIGHT <- 1024
    this$MEDIUMWIDTH <- 256
    this$MEDIUMHEIGHT <- 256
    this$SMALLWIDTH <- 128
    this$SMALLHEIGHT <- 128
    this$SMALL <- "Small"
    this$MEDIUM <- "Medium"
    this$LARGE <- "Large"
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

InventoryUploadMediaUtil.jinit_2 <- function(this, storeFrontInterface, itemInterface) {
    JObject.jinit_0(this)
    InventoryUploadMediaUtil.jfields(this)
        this$storeFrontInterface <- storeFrontInterface
        this$itemInterface <- itemInterface
    invisible(this)
}
InventoryUploadMediaUtil.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(InventoryUploadMediaUtil.jclass); InventoryUploadMediaUtil.jinit_2(this, jp1, jp2); this }

InventoryUploadMediaUtil.jvm_saveFiles_3 <- function(this, byteArray, fileName, mediaData) {
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "CATEGORY"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("Start FileName: ", JR.str(fileName)), this, "saveFiles()")
        }
        if (JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isEmpty_1", fileName)) {
            JR.throw(Exception.jnew_1("Image File Name Was Null"))
        }
        fileUtil <- FileUtil.jm_getInstance_0()
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", URLGLOBALS.jm_getWebappPath_0())
        JR.send(stringBuffer, "jm_append_1", JR.send(this$storeFrontInterface, "jm_getCurrentHostNamePath_0"))
        JR.send(stringBuffer, "jm_append_1", JR.send(this$itemInterface, "jm_getCategory_0"))
        fullPath <- JR.toString(stringBuffer)
        imageDirectoryFile <- AbFile.jm_createAbFile_1(fullPath)
        if (!JR.send(imageDirectoryFile, "jm_isDirectory_0")) {
            JR.throw(Exception.jnew_1("Unable to save file to non existant directory"))
        }
        JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
        JR.send(stringBuffer, "jm_append_1", fullPath)
        JR.send(stringBuffer, "jm_append_1", fileName)
        JR.send(stringBuffer, "jm_append_1", JR.get(AbPathData.jm_getInstance_0(), "EXTENSION_SEP"))
        JR.send(stringBuffer, "jm_append_1", JR.send(mediaData, "jm_getName_0"))
        originalImageFile <- AbFile.jm_createAbFile_1(JR.toString(stringBuffer))
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "CATEGORY"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("Saving Original Image: ", JR.str(originalImageFile)), this, "saveFiles()")
        }
        JR.send(originalImageFile, "jm_createNewFile_0")
        JR.send(fileUtil, "jm_write_2", ByteArrayInputStream.jnew_1(byteArray), originalImageFile)
        uploadMedia <- UploadMediaSingleton.jm_getInstance_0()
        isMediaSupported <- JR.send(uploadMedia, "jm_isWriterSupported_1", JR.send(mediaData, "jm_getName_0")) || JR.send(uploadMedia, "jm_isReaderSupported_1", JR.send(mediaData, "jm_getName_0"))
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "CATEGORY"))) {
            JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
            JR.send(stringBuffer, "jm_append_1", "Is Image Type: ")
            JR.send(stringBuffer, "jm_append_1", JR.send(mediaData, "jm_getName_0"))
            JR.send(stringBuffer, "jm_append_1", " supported: ")
            JR.send(stringBuffer, "jm_appendboolean_1", isMediaSupported)
            JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "saveFiles()")
        }
        defaultMediaData <- MediaData.jm_getDefault_0()
        JR.send(this, "jm_setFileNames_1", fileName)
        if (isMediaSupported) {
            isMediaResizable <- JR.send(uploadMedia, "jm_isWriterMedia_2", JR.send(mediaData, "jm_getName_0"), JR.get(MediaTypeData.jm_getInstance_0(), "RESIZABLE_MEDIA"))
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "CATEGORY"))) {
                JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
                JR.send(stringBuffer, "jm_append_1", "Is ")
                JR.send(stringBuffer, "jm_append_1", JR.toString(mediaData))
                JR.send(stringBuffer, "jm_append_1", " Image Resize Supported:")
                JR.send(stringBuffer, "jm_appendboolean_1", JR.send(uploadMedia, "jm_isSupported_1", JR.send(mediaData, "jm_getName_0")))
                JR.send(stringBuffer, "jm_append_1", " WriterMedia: ")
                JR.send(stringBuffer, "jm_appendboolean_1", isMediaResizable)
                JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "saveFiles()")
            }
            if (isMediaResizable) {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "CATEGORY"))) {
                    JR.send(this$logUtil, "jm_putF_3", JR.concat("Saving Small Image: ", JR.str(JR.send(this$itemInterface, "jm_getSmallImage_0"))), this, "saveFiles()")
                }
                JR.send(this$mediaUtil, "jm_saveImageFile_6", originalImageFile, JR.send(this$itemInterface, "jm_getSmallImage_0"), fullPath, mediaData, this$SMALLWIDTH, this$SMALLHEIGHT)
                JR.send(this$mediaUtil, "jm_saveImageFile_6", originalImageFile, JR.send(this$itemInterface, "jm_getMediumImage_0"), fullPath, mediaData, this$MEDIUMWIDTH, this$MEDIUMHEIGHT)
                JR.send(this$mediaUtil, "jm_saveImageFile_6", originalImageFile, JR.send(this$itemInterface, "jm_getLargeImage_0"), fullPath, mediaData, this$LARGEWIDTH, this$LARGEHEIGHT)
            } else {
                isConvertable <- JR.send(mediaData, "jm_isConvertableTo_1", defaultMediaData)
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "CATEGORY"))) {
                    JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
                    JR.send(stringBuffer, "jm_append_1", "Converting: ")
                    JR.send(stringBuffer, "jm_append_1", JR.send(defaultMediaData, "jm_getName_0"))
                    JR.send(stringBuffer, "jm_append_1", " into ")
                    JR.send(stringBuffer, "jm_append_1", JR.send(mediaData, "jm_getName_0"))
                    JR.send(stringBuffer, "jm_append_1", " if Convertable is it: ")
                    JR.send(stringBuffer, "jm_appendboolean_1", isConvertable)
                    JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "saveFiles()")
                }
                if (isConvertable) {
                    if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "CATEGORY"))) {
                        JR.send(this$logUtil, "jm_putF_3", JR.concat("Saving Small Image: ", JR.str(JR.send(this$itemInterface, "jm_getSmallImage_0"))), this, "saveFiles()")
                    }
                    JR.send(this$mediaUtil, "jm_saveImageFile_6", originalImageFile, JR.send(this$itemInterface, "jm_getSmallImage_0"), fullPath, defaultMediaData, this$SMALLWIDTH, this$SMALLHEIGHT)
                    JR.send(this$mediaUtil, "jm_saveImageFile_6", originalImageFile, JR.send(this$itemInterface, "jm_getMediumImage_0"), fullPath, defaultMediaData, this$MEDIUMWIDTH, this$MEDIUMHEIGHT)
                    JR.send(this$mediaUtil, "jm_saveImageFile_6", originalImageFile, JR.send(this$itemInterface, "jm_getLargeImage_0"), fullPath, defaultMediaData, this$LARGEWIDTH, this$LARGEHEIGHT)
                } else {
                    smallImageFile <- AbFile.jm_createAbFile_1(JR.send(this$itemInterface, "jm_getSmallImage_0"))
                    JR.send(smallImageFile, "jm_createNewFile_0")
                    JR.send(fileUtil, "jm_write_2", ByteArrayInputStream.jnew_1(byteArray), smallImageFile)
                    mediumImageFile <- AbFile.jm_createAbFile_1(JR.send(this$itemInterface, "jm_getMediumImage_0"))
                    JR.send(smallImageFile, "jm_createNewFile_0")
                    JR.send(fileUtil, "jm_write_2", ByteArrayInputStream.jnew_1(byteArray), mediumImageFile)
                    largeImageFile <- AbFile.jm_createAbFile_1(JR.send(this$itemInterface, "jm_getSmallImage_0"))
                    JR.send(largeImageFile, "jm_createNewFile_0")
                    JR.send(fileUtil, "jm_write_2", ByteArrayInputStream.jnew_1(byteArray), largeImageFile)
                }
            }
        }
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "CATEGORY"))) {
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_putF_3", JR.get(commonStrings, "END"), this, "saveFiles()")
        }
        return(this$itemInterface)
}
JR.defineMethod(InventoryUploadMediaUtil.jclass, "jm_saveFiles_3", InventoryUploadMediaUtil.jvm_saveFiles_3)

InventoryUploadMediaUtil.jvm_setFileNames_1 <- function(this, fileName) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.send(this$itemInterface, "jm_getId_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(AbPathData.jm_getInstance_0(), "EXTENSION_SEP"))
        JR.send(stringBuffer, "jm_append_1", JR.send(MediaData.jm_getDefault_0(), "jm_getName_0"))
        END <- JR.toString(stringBuffer)
        JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
        JR.send(stringBuffer, "jm_append_1", fileName)
        JR.send(stringBuffer, "jm_append_1", this$SMALL)
        JR.send(stringBuffer, "jm_append_1", END)
        newImageFileName <- JR.toString(stringBuffer)
        JR.send(this$itemInterface, "jm_setSmallImage_1", newImageFileName)
        JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
        JR.send(stringBuffer, "jm_append_1", fileName)
        JR.send(stringBuffer, "jm_append_1", this$MEDIUM)
        JR.send(stringBuffer, "jm_append_1", END)
        newImageFileName <- JR.toString(stringBuffer)
        JR.send(this$itemInterface, "jm_setMediumImage_1", newImageFileName)
        JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
        JR.send(stringBuffer, "jm_append_1", fileName)
        JR.send(stringBuffer, "jm_append_1", this$LARGE)
        JR.send(stringBuffer, "jm_append_1", END)
        newImageFileName <- JR.toString(stringBuffer)
        JR.send(this$itemInterface, "jm_setLargeImage_1", newImageFileName)
}
JR.defineMethod(InventoryUploadMediaUtil.jclass, "jm_setFileNames_1", InventoryUploadMediaUtil.jvm_setFileNames_1)



