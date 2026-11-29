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
# package org.allbinary.game.physics.velocity

VelocityInterface.jclass <- JR.newClass("VelocityInterface", function() NULL, function() list(BasicVelocityInterface.jclass),
    list(), TRUE)
VelocityInterface.jclinitDone <- FALSE
VelocityInterface.jclinit <- function() {
    if (!VelocityInterface.jclinitDone) {
        VelocityInterface.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
JR.declareMethod(VelocityInterface.jclass, "jm_getMaxForwardVelocity_0")
JR.declareMethod(VelocityInterface.jclass, "jm_getMaxReverseVelocity_0")
JR.declareMethod(VelocityInterface.jclass, "jm_limitMaxXYForwardVelocity_0")
JR.declareMethod(VelocityInterface.jclass, "jm_limitMaxXYReverseVelocity_0")
JR.declareMethod(VelocityInterface.jclass, "jm_limitXYToForwardAndReverseMaxVelocity_0")
JR.declareMethod(VelocityInterface.jclass, "jm_limitMaxXYVelocity_1")
JR.declareMethod(VelocityInterface.jclass, "jm_setMaxForwardVelocity_1")
JR.declareMethod(VelocityInterface.jclass, "jm_setMaxReverseVelocity_1")



