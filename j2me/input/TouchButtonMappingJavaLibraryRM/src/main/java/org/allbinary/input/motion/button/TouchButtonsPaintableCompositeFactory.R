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
# package org.allbinary.input.motion.button

TouchButtonsPaintableCompositeFactory.jclass <- JR.newClass("TouchButtonsPaintableCompositeFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
TouchButtonsPaintableCompositeFactory.jclinitDone <- FALSE
TouchButtonsPaintableCompositeFactory.jclinit <- function() {
    if (!TouchButtonsPaintableCompositeFactory.jclinitDone) {
        TouchButtonsPaintableCompositeFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TouchButtonsPaintableCompositeFactory.jfields <- function(this) {
    invisible(NULL)
}
TouchButtonsPaintableCompositeFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TouchButtonsPaintableCompositeFactory.jfields(this)
    invisible(this)
}
TouchButtonsPaintableCompositeFactory.jnew_0 <- function() { this <- JR.newObject(TouchButtonsPaintableCompositeFactory.jclass); TouchButtonsPaintableCompositeFactory.jinit_0(this); this }

TouchButtonsPaintableCompositeFactory.jm_getInstance_2 <- function(inputMappingInterface, basicColor) {
        return(TouchButtonsPaintableComposite.jnew_2(inputMappingInterface, basicColor))
}



