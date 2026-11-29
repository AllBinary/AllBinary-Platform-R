# Generated Code Do Not Modify
# package org.allbinary.logic.visual.media

ImageIOUtil.jclass <- JR.newClass("ImageIOUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
ImageIOUtil.jclinitDone <- FALSE
ImageIOUtil.jclinit <- function() {
    if (!ImageIOUtil.jclinitDone) {
        ImageIOUtil.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ImageIOUtil.jfields <- function(this) {
    invisible(NULL)
}
ImageIOUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ImageIOUtil.jfields(this)
    invisible(this)
}
ImageIOUtil.jnew_0 <- function() { this <- JR.newObject(ImageIOUtil.jclass); ImageIOUtil.jinit_0(this); this }

ImageIOUtil.jm_read_1 <- function(file) {
        return(ImageIO.jm_read_1(AbFileNativeUtil.jm_get_1(file)))
}

ImageIOUtil.jm_write_3 <- function(renderedImage, name, file) {
        return(ImageIO.jm_write_3(renderedImage, name, AbFileNativeUtil.jm_get_1(file)))
}



