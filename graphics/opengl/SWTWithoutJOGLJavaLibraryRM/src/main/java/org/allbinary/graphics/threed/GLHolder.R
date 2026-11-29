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
# package org.allbinary.graphics.threed

GLHolder.jclass <- JR.newClass("GLHolder", function() JObject.jclass, function() list(),
    list(isCreated = FALSE), FALSE)
GLHolder.jclinitDone <- FALSE
GLHolder.jclinit <- function() {
    if (!GLHolder.jclinitDone) {
        GLHolder.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GLHolder.jfields <- function(this) {
    this$isCreated <- TRUE
    invisible(NULL)
}

GLHolder.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GLHolder.jfields(this)
    invisible(this)
}
GLHolder.jnew_0 <- function() { this <- JR.newObject(GLHolder.jclass); GLHolder.jinit_0(this); this }

GLHolder.jvm_runOnSurfaceCreated_1 <- function(this, renderer) {
}
JR.defineMethod(GLHolder.jclass, "jm_runOnSurfaceCreated_1", GLHolder.jvm_runOnSurfaceCreated_1)

GLHolder.jvm_runOnSurfaceChanged_3 <- function(this, renderer, width, height) {
}
JR.defineMethod(GLHolder.jclass, "jm_runOnSurfaceChanged_3", GLHolder.jvm_runOnSurfaceChanged_3)

GLHolder.jvm_run_1 <- function(this, renderer) {
}
JR.defineMethod(GLHolder.jclass, "jm_run_1", GLHolder.jvm_run_1)



