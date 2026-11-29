# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.graphics.opengles.shader

SimpleCompositeShaderUpdater.jclass <- JR.newClass("SimpleCompositeShaderUpdater", function() CompositeShaderUpdater.jclass, function() list(),
    list(), FALSE)
SimpleCompositeShaderUpdater.jclinitDone <- FALSE
SimpleCompositeShaderUpdater.jclinit <- function() {
    if (!SimpleCompositeShaderUpdater.jclinitDone) {
        SimpleCompositeShaderUpdater.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SimpleCompositeShaderUpdater.jfields <- function(this) {
    invisible(NULL)
}

SimpleCompositeShaderUpdater.jinit_4 <- function(this, uniformBlockArray, uniformArray, attributeArray, attributeHandleArray) {
        CompositeShaderUpdater.jinit_4(this, uniformBlockArray, uniformArray, attributeArray, attributeHandleArray)
        SimpleCompositeShaderUpdater.jfields(this)
    invisible(this)
}
SimpleCompositeShaderUpdater.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(SimpleCompositeShaderUpdater.jclass); SimpleCompositeShaderUpdater.jinit_4(this, jp1, jp2, jp3, jp4); this }



