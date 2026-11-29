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
# package org.allbinary.graphics.font

UpdateMyFontProcessor.jclass <- JR.newClass("UpdateMyFontProcessor", function() MyFontProcessor.jclass, function() list(),
    list(updateMeasurementProcessor = NULL), FALSE)
UpdateMyFontProcessor.jclinitDone <- FALSE
UpdateMyFontProcessor.jclinit <- function() {
    if (!UpdateMyFontProcessor.jclinitDone) {
        UpdateMyFontProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

UpdateMyFontProcessor.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

UpdateMyFontProcessor.jinit_1 <- function(this, keyValueDrawCharArray) {
    MyFontProcessor.jinit_0(this)
    UpdateMyFontProcessor.jfields(this)
        this$updateMeasurementProcessor <- keyValueDrawCharArray
    invisible(this)
}
UpdateMyFontProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(UpdateMyFontProcessor.jclass); UpdateMyFontProcessor.jinit_1(this, jp1); this }

UpdateMyFontProcessor.jvm_process_1 <- function(this, graphics) {
        JR.send(this$updateMeasurementProcessor, "jm_updateMeasurement_1", graphics)
}
JR.defineMethod(UpdateMyFontProcessor.jclass, "jm_process_1", UpdateMyFontProcessor.jvm_process_1)



