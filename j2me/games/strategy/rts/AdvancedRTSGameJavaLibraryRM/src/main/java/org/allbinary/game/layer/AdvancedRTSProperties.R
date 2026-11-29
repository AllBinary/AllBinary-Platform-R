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
# package org.allbinary.game.layer

AdvancedRTSProperties.jclass <- JR.newClass("AdvancedRTSProperties", function() JObject.jclass, function() list(),
    list(shakeListener = NULL, vibration = NULL, duration = 0, waypointBehaviorBase = NULL), FALSE)
AdvancedRTSProperties.jclinitDone <- FALSE
AdvancedRTSProperties.jclinit <- function() {
    if (!AdvancedRTSProperties.jclinitDone) {
        AdvancedRTSProperties.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AdvancedRTSProperties.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

AdvancedRTSProperties.jinit_4 <- function(this, shakeListener, vibration, duration, waypointBehaviorBase) {
    JObject.jinit_0(this)
    AdvancedRTSProperties.jfields(this)
        this$shakeListener <- shakeListener
        this$vibration <- vibration
        this$duration <- duration
        this$waypointBehaviorBase <- waypointBehaviorBase
    invisible(this)
}
AdvancedRTSProperties.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(AdvancedRTSProperties.jclass); AdvancedRTSProperties.jinit_4(this, jp1, jp2, jp3, jp4); this }

AdvancedRTSProperties.jm_createPropertiesSimulated_0 <- function() {
        return(AdvancedRTSProperties.jnew_4(NoShakeAnimationListener.jstatic_NO_SHAKE_ANIMATION_LISTENER(), AllBinaryNoVibration.jstatic_NO_VIBRATION(), 0, WaypointBehaviorBase.jnew_0()))
}

AdvancedRTSProperties.jm_createProperties_0 <- function() {
        return(AdvancedRTSProperties.jnew_4(ShakeAnimationListenerFactory.jm_getInstance_0(), AllBinaryVibration.jm_getInstance_0(), JR.imul(JR.send(JR.send(JR.get(GameConfigurationCentral.jm_getInstance_0(), "VIBRATION"), "jm_getValue_0"), "jm_intValue_0"), 100), WaypointBehaviorBase.jnew_0()))
}



