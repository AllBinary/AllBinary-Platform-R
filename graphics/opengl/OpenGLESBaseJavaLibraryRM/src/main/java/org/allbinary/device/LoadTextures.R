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
# package org.allbinary.device

LoadTextures.jclass <- JR.newClass("LoadTextures", function() JObject.jclass, function() list(),
    list(), FALSE)
LoadTextures.jclinitDone <- FALSE
LoadTextures.jclinit <- function() {
    if (!LoadTextures.jclinitDone) {
        LoadTextures.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

LoadTextures.jfields <- function(this) {
    invisible(NULL)
}
LoadTextures.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LoadTextures.jfields(this)
    invisible(this)
}
LoadTextures.jnew_0 <- function() { this <- JR.newObject(LoadTextures.jclass); LoadTextures.jinit_0(this); this }

LoadTextures.jvm_load_1 <- function(this, gl) {
}
JR.defineMethod(LoadTextures.jclass, "jm_load_1", LoadTextures.jvm_load_1)



