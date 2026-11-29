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
# package org.allbinary.graphics.canvas.transition.progress

ProgressCanvasFactory.jclass <- JR.newClass("ProgressCanvasFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
ProgressCanvasFactory.jcell_PROGRESS_FORM_SCREEN <- NULL
ProgressCanvasFactory.jclinitDone <- FALSE
ProgressCanvasFactory.jclinit <- function() {
    if (!ProgressCanvasFactory.jclinitDone) {
        ProgressCanvasFactory.jclinitDone <<- TRUE
        ProgressCanvasFactory.jcell_PROGRESS_FORM_SCREEN <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
ProgressCanvasFactory.jstatic_PROGRESS_FORM_SCREEN <- function() { ProgressCanvasFactory.jclinit(); ProgressCanvasFactory.jcell_PROGRESS_FORM_SCREEN }
ProgressCanvasFactory.jsetstatic_PROGRESS_FORM_SCREEN <- function(jvalue) { ProgressCanvasFactory.jclinit(); ProgressCanvasFactory.jcell_PROGRESS_FORM_SCREEN <<- jvalue; invisible(jvalue) }

ProgressCanvasFactory.jfields <- function(this) {
    invisible(NULL)
}
ProgressCanvasFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ProgressCanvasFactory.jfields(this)
    invisible(this)
}
ProgressCanvasFactory.jnew_0 <- function() { this <- JR.newObject(ProgressCanvasFactory.jclass); ProgressCanvasFactory.jinit_0(this); this }

ProgressCanvasFactory.jm_getInstance_0 <- function() {
        if (JR.same(ProgressCanvasFactory.jstatic_PROGRESS_FORM_SCREEN(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            ProgressCanvasFactory.jsetstatic_PROGRESS_FORM_SCREEN(AndroidBasicTitleProgressBar.jnew_3(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), JR.get(BasicColorFactory.jm_getInstance_0(), "BLACK"), JR.get(BasicColorFactory.jm_getInstance_0(), "WHITE")))
        }
        return(ProgressCanvasFactory.jstatic_PROGRESS_FORM_SCREEN())
}

ProgressCanvasFactory.jm_getLazyInstance_0 <- function() {
        return(NullPaintable.jm_getInstance_0())
}



