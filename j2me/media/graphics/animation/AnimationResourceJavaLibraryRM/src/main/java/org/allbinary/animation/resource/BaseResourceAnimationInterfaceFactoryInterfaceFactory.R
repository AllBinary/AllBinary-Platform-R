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
# package org.allbinary.animation.resource

BaseResourceAnimationInterfaceFactoryInterfaceFactory.jclass <- JR.newClass("BaseResourceAnimationInterfaceFactoryInterfaceFactory", function() JObject.jclass, function() list(FeatureResourceAnimationInterfaceFactoryInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL, hashtable = NULL, rectangleHashtable = NULL, rectangleArrayOfArraysHashtable = NULL, name = NULL, initialized = FALSE), FALSE)
BaseResourceAnimationInterfaceFactoryInterfaceFactory.jclinitDone <- FALSE
BaseResourceAnimationInterfaceFactoryInterfaceFactory.jclinit <- function() {
    if (!BaseResourceAnimationInterfaceFactoryInterfaceFactory.jclinitDone) {
        BaseResourceAnimationInterfaceFactoryInterfaceFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BaseResourceAnimationInterfaceFactoryInterfaceFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

BaseResourceAnimationInterfaceFactoryInterfaceFactory.jinit_4 <- function(this, name, hashtable, rectangleHashtable, rectangleArrayHashtable) {
    JObject.jinit_0(this)
    BaseResourceAnimationInterfaceFactoryInterfaceFactory.jfields(this)
        this$hashtable <- hashtable
        this$rectangleHashtable <- rectangleHashtable
        this$rectangleArrayOfArraysHashtable <- rectangleArrayHashtable
        this$name <- name
    invisible(this)
}
BaseResourceAnimationInterfaceFactoryInterfaceFactory.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(BaseResourceAnimationInterfaceFactoryInterfaceFactory.jclass); BaseResourceAnimationInterfaceFactoryInterfaceFactory.jinit_4(this, jp1, jp2, jp3, jp4); this }

BaseResourceAnimationInterfaceFactoryInterfaceFactory.jvm_getName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(BaseResourceAnimationInterfaceFactoryInterfaceFactory.jclass, "jm_getName_0", BaseResourceAnimationInterfaceFactoryInterfaceFactory.jvm_getName_0)

BaseResourceAnimationInterfaceFactoryInterfaceFactory.jvm_init_1 <- function(this, level) {
        commonStrings <- CommonStrings.jm_getInstance_0()
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Available List of Animations: "), "jm_append_1", JR.toString(this$hashtable))), this, JR.get(commonStrings, "INIT"))
        JR.send(this, "jm_setInitialized_1", TRUE)
}
JR.defineMethod(BaseResourceAnimationInterfaceFactoryInterfaceFactory.jclass, "jm_init_1", BaseResourceAnimationInterfaceFactoryInterfaceFactory.jvm_init_1)

BaseResourceAnimationInterfaceFactoryInterfaceFactory.jvm_initImageCache_2 <- function(this, imageCache, level) {
}
JR.defineMethod(BaseResourceAnimationInterfaceFactoryInterfaceFactory.jclass, "jm_initImageCache_2", BaseResourceAnimationInterfaceFactoryInterfaceFactory.jvm_initImageCache_2)

BaseResourceAnimationInterfaceFactoryInterfaceFactory.jvm_add_2 <- function(this, resource, animationInterfaceFactoryInterface) {
        if (JR.send(this$hashtable, "jm_containsKey_1", resource)) {
            JR.throw(Exception.jnew_1(JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Resource Already Created: "), "jm_append_1", resource))))
        }
        JR.send(this$hashtable, "jm_put_2", resource, animationInterfaceFactoryInterface)
}
JR.defineMethod(BaseResourceAnimationInterfaceFactoryInterfaceFactory.jclass, "jm_add_2", BaseResourceAnimationInterfaceFactoryInterfaceFactory.jvm_add_2)

BaseResourceAnimationInterfaceFactoryInterfaceFactory.jvm_getBasicAnimationInterfaceFactoryInstance_1 <- function(this, resource) {
        basicAnimationInterfaceFactoryInterfaceCanBeNull <- JR.send(this$hashtable, "jm_get_1", resource)
        if (is.null(basicAnimationInterfaceFactoryInterfaceCanBeNull)) {
            return(NullAnimationFactory.jstatic_NULL_NOT_FOR_USE_ANIMATION_FACTORY())
        }
        return(basicAnimationInterfaceFactoryInterfaceCanBeNull)
}
JR.defineMethod(BaseResourceAnimationInterfaceFactoryInterfaceFactory.jclass, "jm_getBasicAnimationInterfaceFactoryInstance_1", BaseResourceAnimationInterfaceFactoryInterfaceFactory.jvm_getBasicAnimationInterfaceFactoryInstance_1)

BaseResourceAnimationInterfaceFactoryInterfaceFactory.jvm_getRectangle_1 <- function(this, resource) {
        rectangleCanBeNull <- JR.send(this$rectangleHashtable, "jm_get_1", resource)
        if (is.null(rectangleCanBeNull)) {
            return(RectangleFactory.jstatic_SINGLETON())
        }
        return(rectangleCanBeNull)
}
JR.defineMethod(BaseResourceAnimationInterfaceFactoryInterfaceFactory.jclass, "jm_getRectangle_1", BaseResourceAnimationInterfaceFactoryInterfaceFactory.jvm_getRectangle_1)

BaseResourceAnimationInterfaceFactoryInterfaceFactory.jvm_addRectangle_2 <- function(this, resource, rectangle) {
        JR.send(this$rectangleHashtable, "jm_put_2", resource, rectangle)
}
JR.defineMethod(BaseResourceAnimationInterfaceFactoryInterfaceFactory.jclass, "jm_addRectangle_2", BaseResourceAnimationInterfaceFactoryInterfaceFactory.jvm_addRectangle_2)

BaseResourceAnimationInterfaceFactoryInterfaceFactory.jvm_getRectangleArrayOfArrays_1 <- function(this, resource) {
        valueCanBeNull <- JR.send(this$rectangleArrayOfArraysHashtable, "jm_get_1", resource)
        if (!is.null(valueCanBeNull)) {
            rectangleArrayOfArrays <- valueCanBeNull
            return(rectangleArrayOfArrays)
        } else {
            return(RectangleFactory.jstatic_ARRAY_OF_ARRAYS())
        }
}
JR.defineMethod(BaseResourceAnimationInterfaceFactoryInterfaceFactory.jclass, "jm_getRectangleArrayOfArrays_1", BaseResourceAnimationInterfaceFactoryInterfaceFactory.jvm_getRectangleArrayOfArrays_1)

BaseResourceAnimationInterfaceFactoryInterfaceFactory.jvm_addRectangleArrayOfArrays_2 <- function(this, resource, rectangleArrayOfArrays) {
        JR.send(this$rectangleArrayOfArraysHashtable, "jm_put_2", resource, rectangleArrayOfArrays)
}
JR.defineMethod(BaseResourceAnimationInterfaceFactoryInterfaceFactory.jclass, "jm_addRectangleArrayOfArrays_2", BaseResourceAnimationInterfaceFactoryInterfaceFactory.jvm_addRectangleArrayOfArrays_2)

BaseResourceAnimationInterfaceFactoryInterfaceFactory.jvm_isFeature_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(BaseResourceAnimationInterfaceFactoryInterfaceFactory.jclass, "jm_isFeature_0", BaseResourceAnimationInterfaceFactoryInterfaceFactory.jvm_isFeature_0)

BaseResourceAnimationInterfaceFactoryInterfaceFactory.jvm_isLoadingLevel_1 <- function(this, level) {
        resourceLoadingLevelFactory <- ResourceLoadingLevelFactory.jm_getInstance_0()
        if (level == JR.send(JR.get(resourceLoadingLevelFactory, "LOAD_ALL"), "jm_getLevel_0")) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(BaseResourceAnimationInterfaceFactoryInterfaceFactory.jclass, "jm_isLoadingLevel_1", BaseResourceAnimationInterfaceFactoryInterfaceFactory.jvm_isLoadingLevel_1)

BaseResourceAnimationInterfaceFactoryInterfaceFactory.jvm_toString_0 <- function(this) {
        return(JR.toString(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.className(this)), "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "SEMICOLON")), "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "SPACE")), "jm_append_1", this$name)))
}
JR.defineMethod(BaseResourceAnimationInterfaceFactoryInterfaceFactory.jclass, "jm_toString_0", BaseResourceAnimationInterfaceFactoryInterfaceFactory.jvm_toString_0)

BaseResourceAnimationInterfaceFactoryInterfaceFactory.jvm_getHashtable_0 <- function(this) {
        return(this$hashtable)
}
JR.defineMethod(BaseResourceAnimationInterfaceFactoryInterfaceFactory.jclass, "jm_getHashtable_0", BaseResourceAnimationInterfaceFactoryInterfaceFactory.jvm_getHashtable_0)

BaseResourceAnimationInterfaceFactoryInterfaceFactory.jvm_getRectangleHashtable_0 <- function(this) {
        return(this$rectangleHashtable)
}
JR.defineMethod(BaseResourceAnimationInterfaceFactoryInterfaceFactory.jclass, "jm_getRectangleHashtable_0", BaseResourceAnimationInterfaceFactoryInterfaceFactory.jvm_getRectangleHashtable_0)

BaseResourceAnimationInterfaceFactoryInterfaceFactory.jvm_getRectangleArrayOfArraysHashtable_0 <- function(this) {
        return(this$rectangleArrayOfArraysHashtable)
}
JR.defineMethod(BaseResourceAnimationInterfaceFactoryInterfaceFactory.jclass, "jm_getRectangleArrayOfArraysHashtable_0", BaseResourceAnimationInterfaceFactoryInterfaceFactory.jvm_getRectangleArrayOfArraysHashtable_0)

BaseResourceAnimationInterfaceFactoryInterfaceFactory.jvm_setInitialized_1 <- function(this, initialized) {
        this$initialized <- initialized
}
JR.defineMethod(BaseResourceAnimationInterfaceFactoryInterfaceFactory.jclass, "jm_setInitialized_1", BaseResourceAnimationInterfaceFactoryInterfaceFactory.jvm_setInitialized_1)

BaseResourceAnimationInterfaceFactoryInterfaceFactory.jvm_isInitialized_0 <- function(this) {
        return(this$initialized)
}
JR.defineMethod(BaseResourceAnimationInterfaceFactoryInterfaceFactory.jclass, "jm_isInitialized_0", BaseResourceAnimationInterfaceFactoryInterfaceFactory.jvm_isInitialized_0)



