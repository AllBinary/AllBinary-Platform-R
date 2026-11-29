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
# package org.allbinary.media.audio

BaseSoundsFactory.jclass <- JR.newClass("BaseSoundsFactory", function() JObject.jclass, function() list(SoundsFactoryInterface.jclass),
    list(initialized = FALSE), FALSE)
BaseSoundsFactory.jclinitDone <- FALSE
BaseSoundsFactory.jclinit <- function() {
    if (!BaseSoundsFactory.jclinitDone) {
        BaseSoundsFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BaseSoundsFactory.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}
BaseSoundsFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BaseSoundsFactory.jfields(this)
    invisible(this)
}
BaseSoundsFactory.jnew_0 <- function() { this <- JR.newObject(BaseSoundsFactory.jclass); BaseSoundsFactory.jinit_0(this); this }

BaseSoundsFactory.jvm_init_0 <- function(this) {
}
JR.defineMethod(BaseSoundsFactory.jclass, "jm_init_0", BaseSoundsFactory.jvm_init_0)

BaseSoundsFactory.jvm_getSoundInterfaceArray_0 <- function(this) {
        return(JR.newArray(NULL, 0))
}
JR.defineMethod(BaseSoundsFactory.jclass, "jm_getSoundInterfaceArray_0", BaseSoundsFactory.jvm_getSoundInterfaceArray_0)

BaseSoundsFactory.jvm_setInitialized_1 <- function(this, initialized) {
        this$initialized <- initialized
}
JR.defineMethod(BaseSoundsFactory.jclass, "jm_setInitialized_1", BaseSoundsFactory.jvm_setInitialized_1)

BaseSoundsFactory.jvm_isInitialized_0 <- function(this) {
        return(this$initialized)
}
JR.defineMethod(BaseSoundsFactory.jclass, "jm_isInitialized_0", BaseSoundsFactory.jvm_isInitialized_0)



