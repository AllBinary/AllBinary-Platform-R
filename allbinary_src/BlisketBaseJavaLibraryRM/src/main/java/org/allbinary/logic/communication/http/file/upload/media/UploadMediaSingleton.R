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
# package org.allbinary.logic.communication.http.file.upload.media

UploadMediaSingleton.jclass <- JR.newClass("UploadMediaSingleton", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, readerFileTypesHashMap = NULL, writerFileTypesHashMap = NULL), FALSE)
UploadMediaSingleton.jcell_uploadMedia <- NULL
UploadMediaSingleton.jclinitDone <- FALSE
UploadMediaSingleton.jclinit <- function() {
    if (!UploadMediaSingleton.jclinitDone) {
        UploadMediaSingleton.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
UploadMediaSingleton.jstatic_uploadMedia <- function() { UploadMediaSingleton.jclinit(); UploadMediaSingleton.jcell_uploadMedia }
UploadMediaSingleton.jsetstatic_uploadMedia <- function(jvalue) { UploadMediaSingleton.jclinit(); UploadMediaSingleton.jcell_uploadMedia <<- jvalue; invisible(jvalue) }

UploadMediaSingleton.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

UploadMediaSingleton.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    UploadMediaSingleton.jfields(this)
        this$readerFileTypesHashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        this$writerFileTypesHashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        hashMap <- MediaData.jm_toHashMap_0()
        set <- JR.send(hashMap, "jm_keySet_0")
        mediaDataNameArray <- JR.send(set, "jm_toArray_0")
        size <- JR.alength(mediaDataNameArray)
        {
            index <- 0
            while (index < size) {
            mediaDataName <- JR.aget(mediaDataNameArray, index)
            mediaData <- JR.send(hashMap, "jm_get_1", mediaDataName)
            JR.send(this$readerFileTypesHashMap, "jm_put_2", JR.send(mediaData, "jm_getName_0"), JR.send(mediaData, "jm_getType_0"))
                index <- JR.i32(index + 1)
            }
        }
        mediaIOUtil <- MediaIOUtil.jm_getInstance_0()
        RESIZABLE_MEDIA <- JR.get(MediaTypeData.jm_getInstance_0(), "RESIZABLE_MEDIA")
        readerFileTypes <- JR.send(mediaIOUtil, "jm_getReaderFormatNames_0")
        {
            index <- 0
            while (index < JR.alength(readerFileTypes)) {
            JR.send(this$readerFileTypesHashMap, "jm_put_2", JR.aget(readerFileTypes, index), RESIZABLE_MEDIA)
                index <- JR.i32(index + 1)
            }
        }
        writerFileTypes <- JR.send(mediaIOUtil, "jm_getWriterFormatNames_0")
        {
            index <- 0
            while (index < JR.alength(writerFileTypes)) {
            JR.send(this$writerFileTypesHashMap, "jm_put_2", JR.aget(writerFileTypes, index), RESIZABLE_MEDIA)
                index <- JR.i32(index + 1)
            }
        }
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "HTTPREQUEST"))) {
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", "Supported Media Readers: ")
            JR.send(stringBuffer, "jm_append_1", JR.toString(this$readerFileTypesHashMap))
            JR.send(stringBuffer, "jm_append_1", " Writers: ")
            JR.send(stringBuffer, "jm_append_1", JR.toString(this$writerFileTypesHashMap))
            JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        }
    invisible(this)
}
UploadMediaSingleton.jnew_0 <- function() { this <- JR.newObject(UploadMediaSingleton.jclass); UploadMediaSingleton.jinit_0(this); this }

UploadMediaSingleton.jm_getInstance_0 <- function() {
        if (is.null(UploadMediaSingleton.jstatic_uploadMedia())) {
            UploadMediaSingleton.jsetstatic_uploadMedia(UploadMediaSingleton.jnew_0())
        }
        return(UploadMediaSingleton.jstatic_uploadMedia())
}

UploadMediaSingleton.jvm_isReaderSupported_1 <- function(this, mediaFileType) {
        return(JR.send(this$readerFileTypesHashMap, "jm_containsKey_1", mediaFileType))
}
JR.defineMethod(UploadMediaSingleton.jclass, "jm_isReaderSupported_1", UploadMediaSingleton.jvm_isReaderSupported_1)

UploadMediaSingleton.jvm_isWriterSupported_1 <- function(this, mediaFileType) {
        return(JR.send(this$readerFileTypesHashMap, "jm_containsKey_1", mediaFileType))
}
JR.defineMethod(UploadMediaSingleton.jclass, "jm_isWriterSupported_1", UploadMediaSingleton.jvm_isWriterSupported_1)

UploadMediaSingleton.jvm_isSupported_1 <- function(this, mediaFileType) {
        return(JR.send(this, "jm_isReaderSupported_1", mediaFileType) && JR.send(this, "jm_isWriterSupported_1", mediaFileType))
}
JR.defineMethod(UploadMediaSingleton.jclass, "jm_isSupported_1", UploadMediaSingleton.jvm_isSupported_1)

UploadMediaSingleton.jvm_isMedia_2 <- function(this, mediaFileType, aMediaType) {
        return(JR.send(this, "jm_isReaderMedia_2", mediaFileType, aMediaType) && JR.send(this, "jm_isWriterMedia_2", mediaFileType, aMediaType))
}
JR.defineMethod(UploadMediaSingleton.jclass, "jm_isMedia_2", UploadMediaSingleton.jvm_isMedia_2)

UploadMediaSingleton.jvm_isReaderMedia_2 <- function(this, mediaFileType, aMediaType) {
        return(JR.send(this, "jm_isMedia_3", mediaFileType, aMediaType, this$readerFileTypesHashMap))
}
JR.defineMethod(UploadMediaSingleton.jclass, "jm_isReaderMedia_2", UploadMediaSingleton.jvm_isReaderMedia_2)

UploadMediaSingleton.jvm_isWriterMedia_2 <- function(this, mediaFileType, aMediaType) {
        return(JR.send(this, "jm_isMedia_3", mediaFileType, aMediaType, this$writerFileTypesHashMap))
}
JR.defineMethod(UploadMediaSingleton.jclass, "jm_isWriterMedia_2", UploadMediaSingleton.jvm_isWriterMedia_2)

UploadMediaSingleton.jvm_isMedia_3 <- function(this, mediaFileType, aMediaType, hashMap) {
        if (JR.send(hashMap, "jm_containsKey_1", mediaFileType)) {
            mediaType <- JR.send(hashMap, "jm_get_1", mediaFileType)
            if (JR.compareTo(mediaType, aMediaType) == 0) {
                return(TRUE)
            } else {
                return(FALSE)
            }
        } else {
            return(FALSE)
        }
}
JR.defineMethod(UploadMediaSingleton.jclass, "jm_isMedia_3", UploadMediaSingleton.jvm_isMedia_3)



