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

CustomMapGeneratorBaseFactory.jclass <- JR.newClass("CustomMapGeneratorBaseFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
CustomMapGeneratorBaseFactory.jcell_instance <- NULL
CustomMapGeneratorBaseFactory.jclinitDone <- FALSE
CustomMapGeneratorBaseFactory.jclinit <- function() {
    if (!CustomMapGeneratorBaseFactory.jclinitDone) {
        CustomMapGeneratorBaseFactory.jclinitDone <<- TRUE
        CustomMapGeneratorBaseFactory.jcell_instance <<- CustomMapGeneratorBaseFactory.jnew_0()
    }
    invisible(NULL)
}
CustomMapGeneratorBaseFactory.jstatic_instance <- function() { CustomMapGeneratorBaseFactory.jclinit(); CustomMapGeneratorBaseFactory.jcell_instance }
CustomMapGeneratorBaseFactory.jsetstatic_instance <- function(jvalue) { CustomMapGeneratorBaseFactory.jclinit(); CustomMapGeneratorBaseFactory.jcell_instance <<- jvalue; invisible(jvalue) }

CustomMapGeneratorBaseFactory.jfields <- function(this) {
    invisible(NULL)
}

CustomMapGeneratorBaseFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CustomMapGeneratorBaseFactory.jfields(this)
    invisible(this)
}
CustomMapGeneratorBaseFactory.jnew_0 <- function() { this <- JR.newObject(CustomMapGeneratorBaseFactory.jclass); CustomMapGeneratorBaseFactory.jinit_0(this); this }

CustomMapGeneratorBaseFactory.jm_getInstance_0 <- function() {
        return(CustomMapGeneratorBaseFactory.jstatic_instance())
}

CustomMapGeneratorBaseFactory.jvm_create_1 <- function(this, raceTrackGeographicMap) {
        return(CustomMapGeneratorBase.jnew_0())
}
JR.defineMethod(CustomMapGeneratorBaseFactory.jclass, "jm_create_1", CustomMapGeneratorBaseFactory.jvm_create_1)



