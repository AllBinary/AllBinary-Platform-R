# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.layer

SensorAction.jclass <- JR.newClass("SensorAction", function() JObject.jclass, function() list(),
    list(name = NULL), FALSE)
SensorAction.jclinitDone <- FALSE
SensorAction.jclinit <- function() {
    if (!SensorAction.jclinitDone) {
        SensorAction.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SensorAction.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

SensorAction.jinit_1 <- function(this, name) {
    JObject.jinit_0(this)
    SensorAction.jfields(this)
        this$name <- name
    invisible(this)
}
SensorAction.jnew_1 <- function(jp1) { this <- JR.newObject(SensorAction.jclass); SensorAction.jinit_1(this, jp1); this }



