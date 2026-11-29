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

ArtificialIntelligenceLayerManager.jclass <- JR.newClass("ArtificialIntelligenceLayerManager", function() LayerManager.jclass, function() list(),
    list(), FALSE)
ArtificialIntelligenceLayerManager.jclinitDone <- FALSE
ArtificialIntelligenceLayerManager.jclinit <- function() {
    if (!ArtificialIntelligenceLayerManager.jclinitDone) {
        ArtificialIntelligenceLayerManager.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ArtificialIntelligenceLayerManager.jfields <- function(this) {
    invisible(NULL)
}

ArtificialIntelligenceLayerManager.jinit_0 <- function(this) {
        LayerManager.jinit_1(this, LayerManagerNoDebug.jm_getInstance_0())
        ArtificialIntelligenceLayerManager.jfields(this)
    invisible(this)
}
ArtificialIntelligenceLayerManager.jnew_0 <- function() { this <- JR.newObject(ArtificialIntelligenceLayerManager.jclass); ArtificialIntelligenceLayerManager.jinit_0(this); this }



