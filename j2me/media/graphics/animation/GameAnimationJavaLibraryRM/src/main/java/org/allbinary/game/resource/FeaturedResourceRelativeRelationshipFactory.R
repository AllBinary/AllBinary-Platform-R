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
# package org.allbinary.game.resource

FeaturedResourceRelativeRelationshipFactory.jclass <- JR.newClass("FeaturedResourceRelativeRelationshipFactory", function() FeaturedResourceFactory.jclass, function() list(),
    list(basicArrayListUtil = NULL), FALSE)
FeaturedResourceRelativeRelationshipFactory.jcell_INSTANCE <- NULL
FeaturedResourceRelativeRelationshipFactory.jclinitDone <- FALSE
FeaturedResourceRelativeRelationshipFactory.jclinit <- function() {
    if (!FeaturedResourceRelativeRelationshipFactory.jclinitDone) {
        FeaturedResourceRelativeRelationshipFactory.jclinitDone <<- TRUE
        FeaturedResourceRelativeRelationshipFactory.jcell_INSTANCE <<- FeaturedResourceRelativeRelationshipFactory.jnew_0()
    }
    invisible(NULL)
}
FeaturedResourceRelativeRelationshipFactory.jstatic_INSTANCE <- function() { FeaturedResourceRelativeRelationshipFactory.jclinit(); FeaturedResourceRelativeRelationshipFactory.jcell_INSTANCE }
FeaturedResourceRelativeRelationshipFactory.jsetstatic_INSTANCE <- function(jvalue) { FeaturedResourceRelativeRelationshipFactory.jclinit(); FeaturedResourceRelativeRelationshipFactory.jcell_INSTANCE <<- jvalue; invisible(jvalue) }

FeaturedResourceRelativeRelationshipFactory.jfields <- function(this) {
    this$basicArrayListUtil <- BasicArrayListUtil.jm_getInstance_0()
    invisible(NULL)
}

FeaturedResourceRelativeRelationshipFactory.jinit_0 <- function(this) {
    FeaturedResourceFactory.jinit_0(this)
    FeaturedResourceRelativeRelationshipFactory.jfields(this)
    invisible(this)
}
FeaturedResourceRelativeRelationshipFactory.jnew_0 <- function() { this <- JR.newObject(FeaturedResourceRelativeRelationshipFactory.jclass); FeaturedResourceRelativeRelationshipFactory.jinit_0(this); this }

FeaturedResourceRelativeRelationshipFactory.jm_getInstance_0 <- function() {
        return(FeaturedResourceRelativeRelationshipFactory.jstatic_INSTANCE())
}

FeaturedResourceRelativeRelationshipFactory.jvm_getRelativeRelationshipList_2 <- function(this, resource, layer) {
        featureReleaseList <- JR.send(this, "jm_getList_0")
        size <- JR.send(JR.send(this, "jm_getList_0"), "jm_size_0")
        {
            index <- 0
            while (index < size) {
            featureInterface <- JR.aget(JR.get(featureReleaseList, "objectArray"), index)
            if (JR.send(featureInterface, "jm_isFeature_0")) {
                list <- JR.send(featureInterface, "jm_getResourceRelativeRelationshipList_1", resource)
                if (!JR.same(list, JR.send(this$basicArrayListUtil, "jm_getImmutableInstance_0"))) {
                    return(JR.send(this, "jm_duplicate_2", list, layer))
                }
            }
                index <- JR.i32(index + 1)
            }
        }
        JR.throw(Exception.jnew_1(JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Not available for current feature selection or Resource: "), "jm_append_1", resource))))
}
JR.defineMethod(FeaturedResourceRelativeRelationshipFactory.jclass, "jm_getRelativeRelationshipList_2", FeaturedResourceRelativeRelationshipFactory.jvm_getRelativeRelationshipList_2)

FeaturedResourceRelativeRelationshipFactory.jvm_duplicate_2 <- function(this, list, layer) {
        pointFactory <- PointFactory.jm_getInstance_0()
        newList <- BasicArrayListD.jnew_0()
        size <- JR.send(list, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            relativeRelationship <- JR.aget(JR.get(list, "objectArray"), index)
            JR.send(newList, "jm_add_1", RelativeLayerRelationship.jnew_3(layer, JR.send(pointFactory, "jm_createXY_2", JR.send(relativeRelationship, "jm_getX_0"), JR.send(relativeRelationship, "jm_getY_0")), JR.send(BasicArrayListUtil.jm_getInstance_0(), "jm_getImmutableInstance_0")))
                index <- JR.i32(index + 1)
            }
        }
        return(newList)
}
JR.defineMethod(FeaturedResourceRelativeRelationshipFactory.jclass, "jm_duplicate_2", FeaturedResourceRelativeRelationshipFactory.jvm_duplicate_2)



