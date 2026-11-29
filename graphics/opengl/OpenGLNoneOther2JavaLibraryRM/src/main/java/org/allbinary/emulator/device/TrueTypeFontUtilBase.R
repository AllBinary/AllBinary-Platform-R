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
# package org.allbinary.emulator.device

TrueTypeFontUtilBase.jclass <- JR.newClass("TrueTypeFontUtilBase", function() JObject.jclass, function() list(),
    list(), FALSE)
TrueTypeFontUtilBase.jclinitDone <- FALSE
TrueTypeFontUtilBase.jclinit <- function() {
    if (!TrueTypeFontUtilBase.jclinitDone) {
        TrueTypeFontUtilBase.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TrueTypeFontUtilBase.jfields <- function(this) {
    invisible(NULL)
}

TrueTypeFontUtilBase.jinit_1 <- function(this, scale) {
    JObject.jinit_0(this)
    TrueTypeFontUtilBase.jfields(this)
    invisible(this)
}
TrueTypeFontUtilBase.jnew_1 <- function(jp1) { this <- JR.newObject(TrueTypeFontUtilBase.jclass); TrueTypeFontUtilBase.jinit_1(this, jp1); this }

TrueTypeFontUtilBase.jvm_getAsTextureSize_1 <- function(this, textureSize) {
        return(JR.i32(-1))
}
JR.defineMethod(TrueTypeFontUtilBase.jclass, "jm_getAsTextureSize_1", TrueTypeFontUtilBase.jvm_getAsTextureSize_1)

TrueTypeFontUtilBase.jvm_getCellSize_1 <- function(this, cellSize) {
        return(JR.i32(-1))
}
JR.defineMethod(TrueTypeFontUtilBase.jclass, "jm_getCellSize_1", TrueTypeFontUtilBase.jvm_getCellSize_1)



