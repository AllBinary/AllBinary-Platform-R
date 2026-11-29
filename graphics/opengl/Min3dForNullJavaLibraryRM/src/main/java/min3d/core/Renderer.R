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
# package min3d.core

Renderer.jclass <- JR.newClass("Renderer", function() NULL, function() list(),
    list(), TRUE)
Renderer.jclinitDone <- FALSE
Renderer.jclinit <- function() {
    if (!Renderer.jclinitDone) {
        Renderer.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
JR.declareMethod(Renderer.jclass, "jm_onSurfaceCreated_2")
JR.declareMethod(Renderer.jclass, "jm_onSurfaceChanged_3")
JR.declareMethod(Renderer.jclass, "jm_onDrawFrame_1")



