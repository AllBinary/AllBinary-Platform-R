# Generated Code Do Not Modify
# package org.allbinary.media.image

# Shares image operations between the SWT and OpenGL implementations. 
SwtOpenGLESImageBridge.jclass <- JR.newClass("SwtOpenGLESImageBridge", function() JObject.jclass, function() list(),
    list(), FALSE)
SwtOpenGLESImageBridge.jclinitDone <- FALSE
SwtOpenGLESImageBridge.jclinit <- function() {
    if (!SwtOpenGLESImageBridge.jclinitDone) {
        SwtOpenGLESImageBridge.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SwtOpenGLESImageBridge.jfields <- function(this) {
    invisible(NULL)
}

SwtOpenGLESImageBridge.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    SwtOpenGLESImageBridge.jfields(this)
    invisible(this)
}
SwtOpenGLESImageBridge.jnew_0 <- function() { this <- JR.newObject(SwtOpenGLESImageBridge.jclass); SwtOpenGLESImageBridge.jinit_0(this); this }

SwtOpenGLESImageBridge.jm_addImage_2 <- function(util, image) {
        return(JR.send(util, "jm_addImage_1", image))
}

SwtOpenGLESImageBridge.jm_isCustomScaling_2 <- function(util, image) {
        return(JR.send(util, "jm_isCustomScaling_1", image))
}

SwtOpenGLESImageBridge.jm_getOpenGLESImage_1 <- function(image) {
        return(image)
}

SwtOpenGLESImageBridge.jm_getBitmapImage_1 <- function(image) {
        return(JR.send(JR.get(image, "openGLBitmap"), "jm_getImage_0"))
}

SwtOpenGLESImageBridge.jm_asImage_1 <- function(image) {
        return(image)
}



