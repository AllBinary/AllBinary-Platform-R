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
# package org.allbinary.animation

BaseAnimationInterfaceFactoryInterfaceComposite.jclass <- JR.newClass("BaseAnimationInterfaceFactoryInterfaceComposite", function() JObject.jclass, function() list(AnimationInterfaceFactoryInterface.jclass),
    list(basicAnimationInterfaceFactoryInterfaceArray = NULL), FALSE)
BaseAnimationInterfaceFactoryInterfaceComposite.jclinitDone <- FALSE
BaseAnimationInterfaceFactoryInterfaceComposite.jclinit <- function() {
    if (!BaseAnimationInterfaceFactoryInterfaceComposite.jclinitDone) {
        BaseAnimationInterfaceFactoryInterfaceComposite.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BaseAnimationInterfaceFactoryInterfaceComposite.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

BaseAnimationInterfaceFactoryInterfaceComposite.jinit_1 <- function(this, basicAnimationInterfaceFactoryInterfaceArray) {
    JObject.jinit_0(this)
    BaseAnimationInterfaceFactoryInterfaceComposite.jfields(this)
        this$basicAnimationInterfaceFactoryInterfaceArray <- basicAnimationInterfaceFactoryInterfaceArray
    invisible(this)
}
BaseAnimationInterfaceFactoryInterfaceComposite.jnew_1 <- function(jp1) { this <- JR.newObject(BaseAnimationInterfaceFactoryInterfaceComposite.jclass); BaseAnimationInterfaceFactoryInterfaceComposite.jinit_1(this, jp1); this }

BaseAnimationInterfaceFactoryInterfaceComposite.jvm_getInstance_1 <- function(this, instanceId) {
        return(JR.send(NullAnimationFactory.jm_getFactoryInstance_0(), "jm_getInstance_1", 0))
}
JR.defineMethod(BaseAnimationInterfaceFactoryInterfaceComposite.jclass, "jm_getInstance_1", BaseAnimationInterfaceFactoryInterfaceComposite.jvm_getInstance_1)

BaseAnimationInterfaceFactoryInterfaceComposite.jvm_getBasicAnimationInterfaceFactoryInterfaceArray_0 <- function(this) {
        return(this$basicAnimationInterfaceFactoryInterfaceArray)
}
JR.defineMethod(BaseAnimationInterfaceFactoryInterfaceComposite.jclass, "jm_getBasicAnimationInterfaceFactoryInterfaceArray_0", BaseAnimationInterfaceFactoryInterfaceComposite.jvm_getBasicAnimationInterfaceFactoryInterfaceArray_0)

BaseAnimationInterfaceFactoryInterfaceComposite.jvm_setBasicAnimationInterfaceFactoryInterfaceArray_1 <- function(this, basicAnimationInterfaceFactoryInterfaceArray) {
        this$basicAnimationInterfaceFactoryInterfaceArray <- basicAnimationInterfaceFactoryInterfaceArray
}
JR.defineMethod(BaseAnimationInterfaceFactoryInterfaceComposite.jclass, "jm_setBasicAnimationInterfaceFactoryInterfaceArray_1", BaseAnimationInterfaceFactoryInterfaceComposite.jvm_setBasicAnimationInterfaceFactoryInterfaceArray_1)

BaseAnimationInterfaceFactoryInterfaceComposite.jvm_setInitialScale_1 <- function(this, scaleProperties) {
}
JR.defineMethod(BaseAnimationInterfaceFactoryInterfaceComposite.jclass, "jm_setInitialScale_1", BaseAnimationInterfaceFactoryInterfaceComposite.jvm_setInitialScale_1)



