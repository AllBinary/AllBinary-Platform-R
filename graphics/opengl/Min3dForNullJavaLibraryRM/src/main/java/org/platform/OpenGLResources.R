# Generated Code Do Not Modify
# package org.platform

OpenGLResources.jclass <- JR.newClass("OpenGLResources", function() JObject.jclass, function() list(),
    list(), FALSE)
OpenGLResources.jcell_instance <- NULL
OpenGLResources.jclinitDone <- FALSE
OpenGLResources.jclinit <- function() {
    if (!OpenGLResources.jclinitDone) {
        OpenGLResources.jclinitDone <<- TRUE
        OpenGLResources.jcell_instance <<- OpenGLResources.jnew_0()
    }
    invisible(NULL)
}
OpenGLResources.jstatic_instance <- function() { OpenGLResources.jclinit(); OpenGLResources.jcell_instance }
OpenGLResources.jsetstatic_instance <- function(jvalue) { OpenGLResources.jclinit(); OpenGLResources.jcell_instance <<- jvalue; invisible(jvalue) }

OpenGLResources.jfields <- function(this) {
    invisible(NULL)
}
OpenGLResources.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    OpenGLResources.jfields(this)
    invisible(this)
}
OpenGLResources.jnew_0 <- function() { this <- JR.newObject(OpenGLResources.jclass); OpenGLResources.jinit_0(this); this }

OpenGLResources.jm_getInstance_0 <- function() {
        return(OpenGLResources.jstatic_instance())
}

OpenGLResources.jvm_init_0 <- function(this) {
}
JR.defineMethod(OpenGLResources.jclass, "jm_init_0", OpenGLResources.jvm_init_0)

OpenGLResources.jvm_isExcluded_1 <- function(this, name) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(OpenGLResources.jclass, "jm_isExcluded_1", OpenGLResources.jvm_isExcluded_1)

OpenGLResources.jvm_getIdentifier_3 <- function(this, name, defType, defPackage) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(OpenGLResources.jclass, "jm_getIdentifier_3", OpenGLResources.jvm_getIdentifier_3)

OpenGLResources.jvm_openRawResource_1 <- function(this, id) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(OpenGLResources.jclass, "jm_openRawResource_1", OpenGLResources.jvm_openRawResource_1)

OpenGLResources.jvm_openRawResourceFromName_1 <- function(this, resourceName) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(OpenGLResources.jclass, "jm_openRawResourceFromName_1", OpenGLResources.jvm_openRawResourceFromName_1)

OpenGLResources.jvm_getResourceAsStream_1 <- function(this, resourceName) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(OpenGLResources.jclass, "jm_getResourceAsStream_1", OpenGLResources.jvm_getResourceAsStream_1)

OpenGLResources.jvm_getPackageName_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(OpenGLResources.jclass, "jm_getPackageName_0", OpenGLResources.jvm_getPackageName_0)



