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

FeaturedAnimationInterfaceFactoryInterfaceFactory.jclass <- JR.newClass("FeaturedAnimationInterfaceFactoryInterfaceFactory", function() FeaturedResourceFactory.jclass, function() list(),
    list(), FALSE)
FeaturedAnimationInterfaceFactoryInterfaceFactory.jcell_INSTANCE <- NULL
FeaturedAnimationInterfaceFactoryInterfaceFactory.jclinitDone <- FALSE
FeaturedAnimationInterfaceFactoryInterfaceFactory.jclinit <- function() {
    if (!FeaturedAnimationInterfaceFactoryInterfaceFactory.jclinitDone) {
        FeaturedAnimationInterfaceFactoryInterfaceFactory.jclinitDone <<- TRUE
        FeaturedAnimationInterfaceFactoryInterfaceFactory.jcell_INSTANCE <<- FeaturedAnimationInterfaceFactoryInterfaceFactory.jnew_0()
    }
    invisible(NULL)
}
FeaturedAnimationInterfaceFactoryInterfaceFactory.jstatic_INSTANCE <- function() { FeaturedAnimationInterfaceFactoryInterfaceFactory.jclinit(); FeaturedAnimationInterfaceFactoryInterfaceFactory.jcell_INSTANCE }
FeaturedAnimationInterfaceFactoryInterfaceFactory.jsetstatic_INSTANCE <- function(jvalue) { FeaturedAnimationInterfaceFactoryInterfaceFactory.jclinit(); FeaturedAnimationInterfaceFactoryInterfaceFactory.jcell_INSTANCE <<- jvalue; invisible(jvalue) }

FeaturedAnimationInterfaceFactoryInterfaceFactory.jfields <- function(this) {
    invisible(NULL)
}

FeaturedAnimationInterfaceFactoryInterfaceFactory.jinit_0 <- function(this) {
    FeaturedResourceFactory.jinit_0(this)
    FeaturedAnimationInterfaceFactoryInterfaceFactory.jfields(this)
    invisible(this)
}
FeaturedAnimationInterfaceFactoryInterfaceFactory.jnew_0 <- function() { this <- JR.newObject(FeaturedAnimationInterfaceFactoryInterfaceFactory.jclass); FeaturedAnimationInterfaceFactoryInterfaceFactory.jinit_0(this); this }

FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0 <- function() {
        return(FeaturedAnimationInterfaceFactoryInterfaceFactory.jstatic_INSTANCE())
}

FeaturedAnimationInterfaceFactoryInterfaceFactory.jvm_getRectangle_1 <- function(this, resource) {
        return(JR.send(this, "jm_getRectangleXY_3", resource, 0, 0))
}
JR.defineMethod(FeaturedAnimationInterfaceFactoryInterfaceFactory.jclass, "jm_getRectangle_1", FeaturedAnimationInterfaceFactoryInterfaceFactory.jvm_getRectangle_1)

FeaturedAnimationInterfaceFactoryInterfaceFactory.jvm_getRectangleXY_3 <- function(this, resource, x, y) {
        pointFactory <- PointFactory.jm_getInstance_0()
        list <- JR.send(this, "jm_getList_0")
        scale <- JR.send(JR.send(JR.get(GameConfigurationCentral.jm_getInstance_0(), "SCALE"), "jm_getValue_0"), "jm_intValue_0")
        size <- JR.send(JR.send(this, "jm_getList_0"), "jm_size_0")
        {
            index <- 0
            while (index < size) {
            featureInterface <- JR.aget(JR.get(list, "objectArray"), index)
            if (JR.send(featureInterface, "jm_isFeature_0")) {
                rectangle <- JR.send(featureInterface, "jm_getRectangle_1", resource)
                if (!JR.same(rectangle, RectangleFactory.jstatic_SINGLETON())) {
                    return(Rectangle.jnew_3(JR.send(pointFactory, "jm_createXY_2", x, y), (JR.shr((JR.imul(JR.send(rectangle, "jm_getWidth_0"), scale)), 1)), (JR.shr((JR.imul(JR.send(rectangle, "jm_getHeight_0"), scale)), 1))))
                }
            }
                index <- JR.i32(index + 1)
            }
        }
        JR.throw(Exception.jnew_1(JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "No rectangle available for current feature selection or Resource: "), "jm_append_1", resource))))
}
JR.defineMethod(FeaturedAnimationInterfaceFactoryInterfaceFactory.jclass, "jm_getRectangleXY_3", FeaturedAnimationInterfaceFactoryInterfaceFactory.jvm_getRectangleXY_3)

FeaturedAnimationInterfaceFactoryInterfaceFactory.jvm_getProcedural_1 <- function(this, resource) {
        return(JR.send(this, "jm_getBasicAnimationInterfaceFactoryInstance_1", resource))
}
JR.defineMethod(FeaturedAnimationInterfaceFactoryInterfaceFactory.jclass, "jm_getProcedural_1", FeaturedAnimationInterfaceFactoryInterfaceFactory.jvm_getProcedural_1)

FeaturedAnimationInterfaceFactoryInterfaceFactory.jvm_get_1 <- function(this, resource) {
        return(JR.send(this, "jm_getBasicAnimationInterfaceFactoryInstance_1", resource))
}
JR.defineMethod(FeaturedAnimationInterfaceFactoryInterfaceFactory.jclass, "jm_get_1", FeaturedAnimationInterfaceFactoryInterfaceFactory.jvm_get_1)

FeaturedAnimationInterfaceFactoryInterfaceFactory.jvm_getBasicAnimationInterfaceFactoryInstance_1 <- function(this, resource) {
        list <- JR.send(this, "jm_getList_0")
        resourceTypeAvailableList <- BasicArrayListD.jnew_0()
        size <- JR.send(JR.send(this, "jm_getList_0"), "jm_size_0")
        featureInterface <- NULL
        animationInterfaceFactoryInterface <- NULL
        {
            index <- 0
            while (index < size) {
            featureInterface <- JR.aget(JR.get(list, "objectArray"), index)
            if (JR.send(featureInterface, "jm_isFeature_0")) {
                JR.send(resourceTypeAvailableList, "jm_add_1", featureInterface)
                animationInterfaceFactoryInterface <- JR.send(featureInterface, "jm_getBasicAnimationInterfaceFactoryInstance_1", resource)
                if (!JR.same(animationInterfaceFactoryInterface, NullAnimationFactory.jstatic_NULL_NOT_FOR_USE_ANIMATION_FACTORY())) {
                    return(animationInterfaceFactoryInterface)
                }
            }
                index <- JR.i32(index + 1)
            }
        }
        if (JR.send(resourceTypeAvailableList, "jm_size_0") > 0) {
            NO_ANIMATION_AVAILABLE_FROM <- "No animation available from: "
            FOR_FACTORIES <- " factories: "
            FOR_RESOURCE <- " for Resource: "
            HAS_KEY <- " has: "
            RESOURCES_LABEL <- " resources "
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", NO_ANIMATION_AVAILABLE_FROM)
            JR.send(stringBuffer, "jm_appendint_1", JR.send(resourceTypeAvailableList, "jm_size_0"))
            JR.send(stringBuffer, "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "FORWARD_SLASH"))
            JR.send(stringBuffer, "jm_appendint_1", size)
            JR.send(stringBuffer, "jm_append_1", FOR_FACTORIES)
            size2 <- JR.send(resourceTypeAvailableList, "jm_size_0")
            {
                index <- 0
                while (index < size2) {
                JR.send(stringBuffer, "jm_append_1", JR.toString(JR.send(resourceTypeAvailableList, "jm_get_1", index)))
                JR.send(stringBuffer, "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "COMMA_SEP"))
                    index <- JR.i32(index + 1)
                }
            }
            JR.send(stringBuffer, "jm_append_1", FOR_RESOURCE)
            JR.send(stringBuffer, "jm_append_1", resource)
            {
                index <- 0
                while (index < size) {
                JR.send(stringBuffer, "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "NEW_LINE"))
                featureInterface <- JR.aget(JR.get(list, "objectArray"), index)
                if (JR.send(featureInterface, "jm_isFeature_0")) {
                    JR.send(stringBuffer, "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", featureInterface))
                    JR.send(stringBuffer, "jm_append_1", HAS_KEY)
                    JR.send(stringBuffer, "jm_appendint_1", JR.send(JR.send(featureInterface, "jm_getHashtable_0"), "jm_size_0"))
                    JR.send(stringBuffer, "jm_append_1", RESOURCES_LABEL)
                }
                    index <- JR.i32(index + 1)
                }
            }
            JR.throw(Exception.jnew_1(JR.toString(stringBuffer)))
        } else {
            stringBuffer <- StringMaker.jnew_0()
            {
                index <- 0
                while (index < size) {
                featureInterface <- JR.aget(JR.get(list, "objectArray"), index)
                JR.send(stringBuffer, "jm_append_1", JR.toString(featureInterface))
                JR.send(stringBuffer, "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "SPACE"))
                    index <- JR.i32(index + 1)
                }
            }
            result <- JR.toString(stringBuffer)
            JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
            JR.throw(Exception.jnew_1(JR.toString(JR.send(JR.send(JR.send(JR.send(stringBuffer, "jm_append_1", "No feature resource type available for Resource: "), "jm_append_1", resource), "jm_append_1", " Resource Factories Available: "), "jm_append_1", result))))
        }
}
JR.defineMethod(FeaturedAnimationInterfaceFactoryInterfaceFactory.jclass, "jm_getBasicAnimationInterfaceFactoryInstance_1", FeaturedAnimationInterfaceFactoryInterfaceFactory.jvm_getBasicAnimationInterfaceFactoryInstance_1)



