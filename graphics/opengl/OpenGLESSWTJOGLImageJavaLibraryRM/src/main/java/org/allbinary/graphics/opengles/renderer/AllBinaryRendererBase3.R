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
# package org.allbinary.graphics.opengles.renderer

AllBinaryRendererBase3.jclass <- JR.newClass("AllBinaryRendererBase3", function() JObject.jclass, function() list(),
    list(list = NULL), FALSE)
AllBinaryRendererBase3.jclinitDone <- FALSE
AllBinaryRendererBase3.jclinit <- function() {
    if (!AllBinaryRendererBase3.jclinitDone) {
        AllBinaryRendererBase3.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AllBinaryRendererBase3.jfields <- function(this) {
    this$list <- BasicArrayListD.jnew_0()
    invisible(NULL)
}
AllBinaryRendererBase3.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AllBinaryRendererBase3.jfields(this)
    invisible(this)
}
AllBinaryRendererBase3.jnew_0 <- function() { this <- JR.newObject(AllBinaryRendererBase3.jclass); AllBinaryRendererBase3.jinit_0(this); this }

AllBinaryRendererBase3.jvm_update_1 <- function(this, gl) {
        while (JR.send(this$list, "jm_size_0") > 0) {
            openGLESImage <- JR.send(this$list, "jm_removeAt_1", 0)
            if (!is.null(openGLESImage)) {
                JR.send(openGLESImage, "jm_set_1", gl)
            }
        }
}
JR.defineMethod(AllBinaryRendererBase3.jclass, "jm_update_1", AllBinaryRendererBase3.jvm_update_1)

AllBinaryRendererBase3.jvm_add_1 <- function(this, image) {
        JR.send(this$list, "jm_add_1", image)
}
JR.defineMethod(AllBinaryRendererBase3.jclass, "jm_add_1", AllBinaryRendererBase3.jvm_add_1)



