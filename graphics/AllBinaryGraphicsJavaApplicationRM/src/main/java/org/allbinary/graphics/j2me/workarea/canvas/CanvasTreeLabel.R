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
# package org.allbinary.graphics.j2me.workarea.canvas

CanvasTreeLabel.jclass <- JR.newClass("CanvasTreeLabel", function() JObject.jclass, function() list(),
    list(label = NULL), FALSE)
CanvasTreeLabel.jclinitDone <- FALSE
CanvasTreeLabel.jclinit <- function() {
    if (!CanvasTreeLabel.jclinitDone) {
        CanvasTreeLabel.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CanvasTreeLabel.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

CanvasTreeLabel.jinit_1 <- function(this, str) {
    JObject.jinit_0(this)
    CanvasTreeLabel.jfields(this)
        this$label <- str
    invisible(this)
}
CanvasTreeLabel.jnew_1 <- function(jp1) { this <- JR.newObject(CanvasTreeLabel.jclass); CanvasTreeLabel.jinit_1(this, jp1); this }

CanvasTreeLabel.jvm_toString_0 <- function(this) {
        return(this$label)
}
JR.defineMethod(CanvasTreeLabel.jclass, "jm_toString_0", CanvasTreeLabel.jvm_toString_0)



