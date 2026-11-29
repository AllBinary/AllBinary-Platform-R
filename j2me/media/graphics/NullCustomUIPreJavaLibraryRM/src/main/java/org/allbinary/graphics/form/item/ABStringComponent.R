# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item

ABStringComponent.jclass <- JR.newClass("ABStringComponent", function() JObject.jclass, function() list(),
    list(), FALSE)
ABStringComponent.jcell_NULL_STRING_COMPONENT <- NULL
ABStringComponent.jclinitDone <- FALSE
ABStringComponent.jclinit <- function() {
    if (!ABStringComponent.jclinitDone) {
        ABStringComponent.jclinitDone <<- TRUE
        ABStringComponent.jcell_NULL_STRING_COMPONENT <<- ABStringComponent.jnew_2(JR.get(BasicColorFactory.jm_getInstance_0(), "BLACK"), JR.get(BasicColorFactory.jm_getInstance_0(), "WHITE"))
    }
    invisible(NULL)
}
ABStringComponent.jstatic_NULL_STRING_COMPONENT <- function() { ABStringComponent.jclinit(); ABStringComponent.jcell_NULL_STRING_COMPONENT }
ABStringComponent.jsetstatic_NULL_STRING_COMPONENT <- function(jvalue) { ABStringComponent.jclinit(); ABStringComponent.jcell_NULL_STRING_COMPONENT <<- jvalue; invisible(jvalue) }

ABStringComponent.jfields <- function(this) {
    invisible(NULL)
}

ABStringComponent.jinit_2 <- function(this, backgroundBasicColor, foregroundBasicColor) {
    JObject.jinit_0(this)
    ABStringComponent.jfields(this)
    invisible(this)
}
ABStringComponent.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(ABStringComponent.jclass); ABStringComponent.jinit_2(this, jp1, jp2); this }

ABStringComponent.jvm_getBackgroundBasicColor_0 <- function(this) {
        return(JR.get(BasicColorFactory.jm_getInstance_0(), "WHITE"))
}
JR.defineMethod(ABStringComponent.jclass, "jm_getBackgroundBasicColor_0", ABStringComponent.jvm_getBackgroundBasicColor_0)

ABStringComponent.jvm_getForegroundBasicColor_0 <- function(this) {
        return(JR.get(BasicColorFactory.jm_getInstance_0(), "WHITE"))
}
JR.defineMethod(ABStringComponent.jclass, "jm_getForegroundBasicColor_0", ABStringComponent.jvm_getForegroundBasicColor_0)

ABStringComponent.jvm_setForegroundBasicColor_1 <- function(this, foregroundBasicColor) {
}
JR.defineMethod(ABStringComponent.jclass, "jm_setForegroundBasicColor_1", ABStringComponent.jvm_setForegroundBasicColor_1)



