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
# package org.allbinary.animation.image

BaseImageAnimationFactory.jclass <- JR.newClass("BaseImageAnimationFactory", function() JObject.jclass, function() list(AnimationInterfaceFactoryInterface.jclass),
    list(animationFactoryImageScaleUtil = NULL, image = NULL, animationBehaviorFactory = NULL, sequenceArray = NULL, animationFactoryInitializationVisitor = NULL, scaleProperties = NULL), FALSE)
BaseImageAnimationFactory.jclinitDone <- FALSE
BaseImageAnimationFactory.jclinit <- function() {
    if (!BaseImageAnimationFactory.jclinitDone) {
        BaseImageAnimationFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BaseImageAnimationFactory.jfields <- function(this) {
    this$animationFactoryImageScaleUtil <- AnimationFactoryImageScaleUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$scaleProperties <- ScaleProperties.jstatic_instance()
    invisible(NULL)
}

BaseImageAnimationFactory.jinit_7 <- function(this, image, sequenceArray, width, height, dx, dy, animationBehaviorFactory) {
    JObject.jinit_0(this)
    BaseImageAnimationFactory.jfields(this)
        this$animationFactoryInitializationVisitor <- AnimationFactoryInitializationVisitor.jnew_0()
        this$image <- image
        JR.set(this$animationFactoryInitializationVisitor, "width", width)
        JR.set(this$animationFactoryInitializationVisitor, "height", height)
        this$animationBehaviorFactory <- animationBehaviorFactory
        this$sequenceArray <- sequenceArray
        JR.set(this$animationFactoryInitializationVisitor, "dx", dx)
        JR.set(this$animationFactoryInitializationVisitor, "dy", dy)
    invisible(this)
}
BaseImageAnimationFactory.jnew_7 <- function(jp1, jp2, jp3, jp4, jp5, jp6, jp7) { this <- JR.newObject(BaseImageAnimationFactory.jclass); BaseImageAnimationFactory.jinit_7(this, jp1, jp2, jp3, jp4, jp5, jp6, jp7); this }

BaseImageAnimationFactory.jm_createFactoryBase_5 <- function(image, sequenceArray, width, height, animationBehaviorFactory) {
        return(BaseImageAnimationFactory.jnew_7(image, sequenceArray, width, height, 0, 0, animationBehaviorFactory))
}

BaseImageAnimationFactory.jvm_getInstance_1 <- function(this, instanceId) {
        return(JR.send(NullAnimationFactory.jm_getFactoryInstance_0(), "jm_getInstance_1", instanceId))
}
JR.defineMethod(BaseImageAnimationFactory.jclass, "jm_getInstance_1", BaseImageAnimationFactory.jvm_getInstance_1)

BaseImageAnimationFactory.jvm_getImage_0 <- function(this) {
        return(this$image)
}
JR.defineMethod(BaseImageAnimationFactory.jclass, "jm_getImage_0", BaseImageAnimationFactory.jvm_getImage_0)

BaseImageAnimationFactory.jvm_getSequenceArray_0 <- function(this) {
        return(this$sequenceArray)
}
JR.defineMethod(BaseImageAnimationFactory.jclass, "jm_getSequenceArray_0", BaseImageAnimationFactory.jvm_getSequenceArray_0)

BaseImageAnimationFactory.jvm_setInitialScale_1 <- function(this, scaleProperties) {
        this$scaleProperties <- scaleProperties
        if (JR.get(this$scaleProperties, "shouldScale")) {
            JR.set(this$scaleProperties, "scaleWidth", JR.d2i((JR.get(this$animationFactoryInitializationVisitor, "width") * JR.get(this$scaleProperties, "scaleX"))))
            JR.set(this$scaleProperties, "scaleHeight", JR.d2i((JR.get(this$animationFactoryInitializationVisitor, "height") * JR.get(this$scaleProperties, "scaleY"))))
        } else {
            invisible(NULL)
        }
}
JR.defineMethod(BaseImageAnimationFactory.jclass, "jm_setInitialScale_1", BaseImageAnimationFactory.jvm_setInitialScale_1)

BaseImageAnimationFactory.jvm_getAnimationFactoryInitializationVisitorP_0 <- function(this) {
        return(this$animationFactoryInitializationVisitor)
}
JR.defineMethod(BaseImageAnimationFactory.jclass, "jm_getAnimationFactoryInitializationVisitorP_0", BaseImageAnimationFactory.jvm_getAnimationFactoryInitializationVisitorP_0)

BaseImageAnimationFactory.jvm_getScalePropertiesP_0 <- function(this) {
        return(this$scaleProperties)
}
JR.defineMethod(BaseImageAnimationFactory.jclass, "jm_getScalePropertiesP_0", BaseImageAnimationFactory.jvm_getScalePropertiesP_0)

BaseImageAnimationFactory.jvm_toString_0 <- function(this) {
        commonSeps <- CommonSeps.jm_getInstance_0()
        commonLabels <- CommonLabels.jm_getInstance_0()
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.sendSuper(BaseImageAnimationFactory.jclass, this, "jm_toString_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(commonLabels, "HEIGHT_LABEL"))
        JR.send(stringBuffer, "jm_appendint_1", JR.send(this$image, "jm_getHeight_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(commonSeps, "SPACE"))
        JR.send(stringBuffer, "jm_append_1", JR.toString(this$animationFactoryInitializationVisitor))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(BaseImageAnimationFactory.jclass, "jm_toString_0", BaseImageAnimationFactory.jvm_toString_0)



