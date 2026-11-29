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
# package org.allbinary.ai

ArtificialIntelligenceFactory.jclass <- JR.newClass("ArtificialIntelligenceFactory", function() JObject.jclass, function() list(ArtificialIntelligenceFactoryInterface.jclass),
    list(), FALSE)
ArtificialIntelligenceFactory.jclinitDone <- FALSE
ArtificialIntelligenceFactory.jclinit <- function() {
    if (!ArtificialIntelligenceFactory.jclinitDone) {
        ArtificialIntelligenceFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ArtificialIntelligenceFactory.jfields <- function(this) {
    invisible(NULL)
}
ArtificialIntelligenceFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ArtificialIntelligenceFactory.jfields(this)
    invisible(this)
}
ArtificialIntelligenceFactory.jnew_0 <- function() { this <- JR.newObject(ArtificialIntelligenceFactory.jclass); ArtificialIntelligenceFactory.jinit_0(this); this }

ArtificialIntelligenceFactory.jvm_getInstance_1 <- function(this, anyType) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(ArtificialIntelligenceFactory.jclass, "jm_getInstance_1", ArtificialIntelligenceFactory.jvm_getInstance_1)



