# 
# To change this license header, choose License Headers in Project Properties. 
# To change this template file, choose Tools | Templates 
# and open the template in the editor.  
# Generated Code Do Not Modify
# package org.allbinary.media.image

ImagePersistanceUtil.jclass <- JR.newClass("ImagePersistanceUtil", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL), FALSE)
ImagePersistanceUtil.jcell_instance <- NULL
ImagePersistanceUtil.jclinitDone <- FALSE
ImagePersistanceUtil.jclinit <- function() {
    if (!ImagePersistanceUtil.jclinitDone) {
        ImagePersistanceUtil.jclinitDone <<- TRUE
        ImagePersistanceUtil.jcell_instance <<- ImagePersistanceUtil.jnew_0()
    }
    invisible(NULL)
}
ImagePersistanceUtil.jstatic_instance <- function() { ImagePersistanceUtil.jclinit(); ImagePersistanceUtil.jcell_instance }
ImagePersistanceUtil.jsetstatic_instance <- function(jvalue) { ImagePersistanceUtil.jclinit(); ImagePersistanceUtil.jcell_instance <<- jvalue; invisible(jvalue) }

ImagePersistanceUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
}
ImagePersistanceUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ImagePersistanceUtil.jfields(this)
    invisible(this)
}
ImagePersistanceUtil.jnew_0 <- function() { this <- JR.newObject(ImagePersistanceUtil.jclass); ImagePersistanceUtil.jinit_0(this); this }

ImagePersistanceUtil.jm_getInstance_0 <- function() {
        return(ImagePersistanceUtil.jstatic_instance())
}

ImagePersistanceUtil.jvm_saveWithBatik_2 <- function(this, file, bufferedImage) {
        batikPNGImageWriter <- PNGImageWriter.jnew_0()
        fileOutputStream <- AbFileOutputStream.jm_createFromAbFile_1(file)
        tryCatch({
            {
            JR.send(batikPNGImageWriter, "jm_writeImage_2", bufferedImage, fileOutputStream)
        }
        }, finally = {
            JR.send(fileOutputStream, "jm_flush_0")
            JR.send(StreamUtil.jm_getInstance_0(), "jm_close_1", fileOutputStream)
        })
        JR.send(this$logUtil, "jm_putF_3", JR.concat("Wrote Image: ", JR.str(JR.send(file, "jm_getAbsolutePath_0"))), this, JR.get(this$commonStrings, "SAVE"))
}
JR.defineMethod(ImagePersistanceUtil.jclass, "jm_saveWithBatik_2", ImagePersistanceUtil.jvm_saveWithBatik_2)

ImagePersistanceUtil.jvm_saveWithImageIO_2 <- function(this, jp1, jp2) {
}
JR.defineMethod(ImagePersistanceUtil.jclass, "jm_saveWithImageIO_2", ImagePersistanceUtil.jvm_saveWithImageIO_2)



