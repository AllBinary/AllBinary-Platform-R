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
# package org.allbinary.animation.transition

AnimationListenerInterface.jclass <- JR.newClass("AnimationListenerInterface", function() NULL, function() list(),
    list(), TRUE)
AnimationListenerInterface.jclinitDone <- FALSE
AnimationListenerInterface.jclinit <- function() {
    if (!AnimationListenerInterface.jclinitDone) {
        AnimationListenerInterface.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
JR.declareMethod(AnimationListenerInterface.jclass, "jm_onPlatformAnimationStart_0")
JR.declareMethod(AnimationListenerInterface.jclass, "jm_onPlatformAnimationEnd_0")
JR.declareMethod(AnimationListenerInterface.jclass, "jm_onPlatformAnimationRepeat_0")



