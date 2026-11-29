#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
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

ArtificialIntelligence.jclass <- JR.newClass("ArtificialIntelligence", function() JObject.jclass, function() list(ArtificialIntelligenceInterface.jclass),
    list(), FALSE)
ArtificialIntelligence.jcell_AI_ID <- 0
ArtificialIntelligence.jcell_instance <- NULL
ArtificialIntelligence.jclinitDone <- FALSE
ArtificialIntelligence.jclinit <- function() {
    if (!ArtificialIntelligence.jclinitDone) {
        ArtificialIntelligence.jclinitDone <<- TRUE
        ArtificialIntelligence.jcell_AI_ID <<- 2
        ArtificialIntelligence.jcell_instance <<- ArtificialIntelligence.jnew_0()
    }
    invisible(NULL)
}
ArtificialIntelligence.jstatic_AI_ID <- function() { ArtificialIntelligence.jclinit(); ArtificialIntelligence.jcell_AI_ID }
ArtificialIntelligence.jsetstatic_AI_ID <- function(jvalue) { ArtificialIntelligence.jclinit(); ArtificialIntelligence.jcell_AI_ID <<- jvalue; invisible(jvalue) }
ArtificialIntelligence.jstatic_instance <- function() { ArtificialIntelligence.jclinit(); ArtificialIntelligence.jcell_instance }
ArtificialIntelligence.jsetstatic_instance <- function(jvalue) { ArtificialIntelligence.jclinit(); ArtificialIntelligence.jcell_instance <<- jvalue; invisible(jvalue) }

ArtificialIntelligence.jfields <- function(this) {
    invisible(NULL)
}

ArtificialIntelligence.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ArtificialIntelligence.jfields(this)
    invisible(this)
}
ArtificialIntelligence.jnew_0 <- function() { this <- JR.newObject(ArtificialIntelligence.jclass); ArtificialIntelligence.jinit_0(this); this }

ArtificialIntelligence.jm_getInstance_0 <- function() {
        return(ArtificialIntelligence.jstatic_instance())
}

ArtificialIntelligence.jvm_processAI_1 <- function(this, layerManager) {
}
JR.defineMethod(ArtificialIntelligence.jclass, "jm_processAI_1", ArtificialIntelligence.jvm_processAI_1)

ArtificialIntelligence.jvm_getId_0 <- function(this) {
        return(1)
}
JR.defineMethod(ArtificialIntelligence.jclass, "jm_getId_0", ArtificialIntelligence.jvm_getId_0)



