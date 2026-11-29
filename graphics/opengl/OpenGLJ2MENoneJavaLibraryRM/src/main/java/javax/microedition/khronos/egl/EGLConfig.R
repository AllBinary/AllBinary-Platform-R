# Generated Code Do Not Modify
# package javax.microedition.khronos.egl

EGLConfig.jclass <- JR.newClass("EGLConfig", function() JObject.jclass, function() list(),
    list(), FALSE)
EGLConfig.jclinitDone <- FALSE
EGLConfig.jclinit <- function() {
    if (!EGLConfig.jclinitDone) {
        EGLConfig.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

EGLConfig.jfields <- function(this) {
    invisible(NULL)
}

EGLConfig.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    EGLConfig.jfields(this)
        JR.throw(RuntimeException.jnew_0())
    invisible(this)
}
EGLConfig.jnew_0 <- function() { this <- JR.newObject(EGLConfig.jclass); EGLConfig.jinit_0(this); this }



