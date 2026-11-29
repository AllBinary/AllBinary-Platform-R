# Generated Code Do Not Modify
# package org.allbinary.logic.visual.media

MediaIOUtil.jclass <- JR.newClass("MediaIOUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
MediaIOUtil.jcell_instance <- NULL
MediaIOUtil.jclinitDone <- FALSE
MediaIOUtil.jclinit <- function() {
    if (!MediaIOUtil.jclinitDone) {
        MediaIOUtil.jclinitDone <<- TRUE
        MediaIOUtil.jcell_instance <<- MediaIOUtil.jnew_0()
    }
    invisible(NULL)
}
MediaIOUtil.jstatic_instance <- function() { MediaIOUtil.jclinit(); MediaIOUtil.jcell_instance }
MediaIOUtil.jsetstatic_instance <- function(jvalue) { MediaIOUtil.jclinit(); MediaIOUtil.jcell_instance <<- jvalue; invisible(jvalue) }

MediaIOUtil.jfields <- function(this) {
    invisible(NULL)
}
MediaIOUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    MediaIOUtil.jfields(this)
    invisible(this)
}
MediaIOUtil.jnew_0 <- function() { this <- JR.newObject(MediaIOUtil.jclass); MediaIOUtil.jinit_0(this); this }

MediaIOUtil.jm_getInstance_0 <- function() {
        return(MediaIOUtil.jstatic_instance())
}

MediaIOUtil.jvm_getReaderFormatNames_0 <- function(this) {
        return(ImageIO.jm_getReaderFormatNames_0())
}
JR.defineMethod(MediaIOUtil.jclass, "jm_getReaderFormatNames_0", MediaIOUtil.jvm_getReaderFormatNames_0)

MediaIOUtil.jvm_getWriterFormatNames_0 <- function(this) {
        return(ImageIO.jm_getWriterFormatNames_0())
}
JR.defineMethod(MediaIOUtil.jclass, "jm_getWriterFormatNames_0", MediaIOUtil.jvm_getWriterFormatNames_0)



