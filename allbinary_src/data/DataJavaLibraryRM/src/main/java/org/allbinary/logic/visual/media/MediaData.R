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

MediaData.jclass <- JR.newClass("MediaData", function() JObject.jclass, function() list(),
    list(name = NULL, type = NULL, extension = NULL), FALSE)
MediaData.jcell_hashMap <- NULL
MediaData.jclinitDone <- FALSE
MediaData.jclinit <- function() {
    if (!MediaData.jclinitDone) {
        MediaData.jclinitDone <<- TRUE
        MediaData.jcell_hashMap <<- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
    }
    invisible(NULL)
}
MediaData.jstatic_hashMap <- function() { MediaData.jclinit(); MediaData.jcell_hashMap }
MediaData.jsetstatic_hashMap <- function(jvalue) { MediaData.jclinit(); MediaData.jcell_hashMap <<- jvalue; invisible(jvalue) }

MediaData.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

MediaData.jinit_1 <- function(this, a_Name) {
    JObject.jinit_0(this)
    MediaData.jfields(this)
        this$name <- a_Name
        this$extension <- JR.concat(".", JR.str(this$name))
        this$type <- JR.get(MediaTypeData.jm_getInstance_0(), "NOT_RESIZABLE_MEDIA")
        JR.send(MediaData.jstatic_hashMap(), "jm_put_2", a_Name, this)
    invisible(this)
}
MediaData.jnew_1 <- function(jp1) { this <- JR.newObject(MediaData.jclass); MediaData.jinit_1(this, jp1); this }

MediaData.jvm_getName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(MediaData.jclass, "jm_getName_0", MediaData.jvm_getName_0)

MediaData.jvm_getType_0 <- function(this) {
        return(this$type)
}
JR.defineMethod(MediaData.jclass, "jm_getType_0", MediaData.jvm_getType_0)

MediaData.jvm_getExtension_0 <- function(this) {
        return(this$extension)
}
JR.defineMethod(MediaData.jclass, "jm_getExtension_0", MediaData.jvm_getExtension_0)

MediaData.jvm_isConvertableTo_1 <- function(this, mediaData) {
        if (JR.same(this, JR.get(MediaDataFactory.jm_getInstance_0(), "GIF")) && JR.same(mediaData, JR.get(MediaDataFactory.jm_getInstance_0(), "JPG"))) {
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(MediaData.jclass, "jm_isConvertableTo_1", MediaData.jvm_isConvertableTo_1)

MediaData.jvm_toString_0 <- function(this) {
        return(JR.send(this, "jm_getName_0"))
}
JR.defineMethod(MediaData.jclass, "jm_toString_0", MediaData.jvm_toString_0)

MediaData.jm_get_1 <- function(a_Name) {
        mediaData <- JR.send(MediaData.jstatic_hashMap(), "jm_get_1", a_Name)
        if (!is.null(mediaData)) {
            return(mediaData)
        } else {
            JR.throw(Exception.jnew_1("No Such MediaData"))
        }
}

MediaData.jm_getDefault_0 <- function() {
        return(JR.get(MediaDataFactory.jm_getInstance_0(), "JPG"))
}

MediaData.jm_toHashMap_0 <- function() {
        return(MediaData.jstatic_hashMap())
}



