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
# package org.allbinary.media.graphics.geography.map.racetrack

CustomMapGeneratorFactory.jclass <- JR.newClass("CustomMapGeneratorFactory", function() CustomMapGeneratorBaseFactory.jclass, function() list(),
    list(), FALSE)
CustomMapGeneratorFactory.jclinitDone <- FALSE
CustomMapGeneratorFactory.jclinit <- function() {
    if (!CustomMapGeneratorFactory.jclinitDone) {
        CustomMapGeneratorFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CustomMapGeneratorFactory.jfields <- function(this) {
    invisible(NULL)
}
CustomMapGeneratorFactory.jinit_0 <- function(this) {
    CustomMapGeneratorBaseFactory.jinit_0(this)
    CustomMapGeneratorFactory.jfields(this)
    invisible(this)
}
CustomMapGeneratorFactory.jnew_0 <- function() { this <- JR.newObject(CustomMapGeneratorFactory.jclass); CustomMapGeneratorFactory.jinit_0(this); this }

CustomMapGeneratorFactory.jvm_create_1 <- function(this, raceTrackGeographicMap) {
        return(CustomMapGenerator.jnew_1(raceTrackGeographicMap))
}
JR.defineMethod(CustomMapGeneratorFactory.jclass, "jm_create_1", CustomMapGeneratorFactory.jvm_create_1)



