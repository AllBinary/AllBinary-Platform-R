# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.media

ScaleProperties.jclass <- JR.newClass("ScaleProperties", function() JObject.jclass, function() list(),
    list(scaleX = 0, scaleY = 0, scaleWidth = 0, scaleHeight = 0, shouldScale = FALSE), FALSE)
ScaleProperties.jcell_instance <- NULL
ScaleProperties.jclinitDone <- FALSE
ScaleProperties.jclinit <- function() {
    if (!ScaleProperties.jclinitDone) {
        ScaleProperties.jclinitDone <<- TRUE
        ScaleProperties.jcell_instance <<- ScaleProperties.jnew_0()
    }
    invisible(NULL)
}
ScaleProperties.jstatic_instance <- function() { ScaleProperties.jclinit(); ScaleProperties.jcell_instance }
ScaleProperties.jsetstatic_instance <- function(jvalue) { ScaleProperties.jclinit(); ScaleProperties.jcell_instance <<- jvalue; invisible(jvalue) }

ScaleProperties.jfields <- function(this) {
    this$scaleX <- 1.0
    this$scaleY <- 1.0
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}
ScaleProperties.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ScaleProperties.jfields(this)
    invisible(this)
}
ScaleProperties.jnew_0 <- function() { this <- JR.newObject(ScaleProperties.jclass); ScaleProperties.jinit_0(this); this }

ScaleProperties.jvm_toString_0 <- function(this) {
        return(JR.toString(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(CommonLabels.jm_getInstance_0(), "COLON_SEP")), "jm_appendboolean_1", this$shouldScale), "jm_append_1", "scaleX: "), "jm_appendfloat_1", this$scaleX), "jm_append_1", "scaleY: "), "jm_appendfloat_1", this$scaleY), "jm_append_1", "scaleWidth: "), "jm_appendint_1", this$scaleWidth), "jm_append_1", "scaleHeight: "), "jm_appendint_1", this$scaleHeight)))
}
JR.defineMethod(ScaleProperties.jclass, "jm_toString_0", ScaleProperties.jvm_toString_0)



