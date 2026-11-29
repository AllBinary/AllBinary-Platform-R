# Generated Code Do Not Modify
# package org.allbinary.graphics.font

#OpenGLESBaseJ2MEJavaLibrary
FontDebugBase.jclass <- JR.newClass("FontDebugBase", function() JObject.jclass, function() list(),
    list(SET_FONT = NULL), FALSE)
FontDebugBase.jcell_instanceBase <- NULL
FontDebugBase.jclinitDone <- FALSE
FontDebugBase.jclinit <- function() {
    if (!FontDebugBase.jclinitDone) {
        FontDebugBase.jclinitDone <<- TRUE
        FontDebugBase.jcell_instanceBase <<- FontDebugBase.jnew_0()
    }
    invisible(NULL)
}
FontDebugBase.jstatic_instanceBase <- function() { FontDebugBase.jclinit(); FontDebugBase.jcell_instanceBase }
FontDebugBase.jsetstatic_instanceBase <- function(jvalue) { FontDebugBase.jclinit(); FontDebugBase.jcell_instanceBase <<- jvalue; invisible(jvalue) }

FontDebugBase.jfields <- function(this) {
    this$SET_FONT <- "setFont"
    invisible(NULL)
}
FontDebugBase.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    FontDebugBase.jfields(this)
    invisible(this)
}
FontDebugBase.jnew_0 <- function() { this <- JR.newObject(FontDebugBase.jclass); FontDebugBase.jinit_0(this); this }

FontDebugBase.jm_getInstance_0 <- function() {
        return(FontDebugBase.jstatic_instanceBase())
}

FontDebugBase.jvm_debugMetrics_4 <- function(this, currentFont, convertedTextSize, displayMetrics, stringBuffer) {
}
JR.defineMethod(FontDebugBase.jclass, "jm_debugMetrics_4", FontDebugBase.jvm_debugMetrics_4)

FontDebugBase.jvm_debugDpi_2 <- function(this, densityDpi, stringBuffer) {
}
JR.defineMethod(FontDebugBase.jclass, "jm_debugDpi_2", FontDebugBase.jvm_debugDpi_2)

FontDebugBase.jvm_debugDimension_4 <- function(this, currentFont, convertedTextSize, longestDimensionTotalPixels, stringBuffer) {
}
JR.defineMethod(FontDebugBase.jclass, "jm_debugDimension_4", FontDebugBase.jvm_debugDimension_4)



