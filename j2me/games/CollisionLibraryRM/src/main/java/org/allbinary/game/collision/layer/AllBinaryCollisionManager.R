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
# package org.allbinary.game.collision.layer

AllBinaryCollisionManager.jclass <- JR.newClass("AllBinaryCollisionManager", function() JObject.jclass, function() list(),
    list(), FALSE)
AllBinaryCollisionManager.jcell_allBinaryCollisionManager <- NULL
AllBinaryCollisionManager.jclinitDone <- FALSE
AllBinaryCollisionManager.jclinit <- function() {
    if (!AllBinaryCollisionManager.jclinitDone) {
        AllBinaryCollisionManager.jclinitDone <<- TRUE
        AllBinaryCollisionManager.jcell_allBinaryCollisionManager <<- AllBinaryCollisionManager.jnew_0()
    }
    invisible(NULL)
}
AllBinaryCollisionManager.jstatic_allBinaryCollisionManager <- function() { AllBinaryCollisionManager.jclinit(); AllBinaryCollisionManager.jcell_allBinaryCollisionManager }
AllBinaryCollisionManager.jsetstatic_allBinaryCollisionManager <- function(jvalue) { AllBinaryCollisionManager.jclinit(); AllBinaryCollisionManager.jcell_allBinaryCollisionManager <<- jvalue; invisible(jvalue) }

AllBinaryCollisionManager.jfields <- function(this) {
    invisible(NULL)
}

AllBinaryCollisionManager.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AllBinaryCollisionManager.jfields(this)
    invisible(this)
}
AllBinaryCollisionManager.jnew_0 <- function() { this <- JR.newObject(AllBinaryCollisionManager.jclass); AllBinaryCollisionManager.jinit_0(this); this }

AllBinaryCollisionManager.jm_getInstance_0 <- function() {
        return(AllBinaryCollisionManager.jstatic_allBinaryCollisionManager())
}

AllBinaryCollisionManager.jvm_process_3 <- function(this, layerManager, collidableInterfaceCompositeInterface, startIndex) {
        size <- JR.send(layerManager, "jm_getSize_0")
        {
            index <- JR.i32(startIndex + 1)
            while (index < size) {
            collidableInterfaceCompositeInterface2 <- JR.send(layerManager, "jm_getLayerAt_1", index)
            JR.send(this, "jm_collide_3", layerManager, collidableInterfaceCompositeInterface, collidableInterfaceCompositeInterface2)
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(AllBinaryCollisionManager.jclass, "jm_process_3", AllBinaryCollisionManager.jvm_process_3)

AllBinaryCollisionManager.jvm_collide_3 <- function(this, layerManager, collidableInterfaceCompositeInterface, collidableInterfaceCompositeInterface2) {
        collidableBase2 <- JR.send(collidableInterfaceCompositeInterface2, "jm_getCollidableInferface_0")
        collidableBase <- JR.send(collidableInterfaceCompositeInterface, "jm_getCollidableInferface_0")
        if (JR.send(collidableBase2, "jm_isCollidable_1", collidableInterfaceCompositeInterface)) {
            if (JR.send(collidableBase, "jm_isCollisionInterface_2", collidableInterfaceCompositeInterface, collidableInterfaceCompositeInterface2)) {
                JR.send(collidableBase, "jm_collideInterface_2", collidableInterfaceCompositeInterface, collidableInterfaceCompositeInterface2)
                JR.send(collidableBase2, "jm_collideInterface_2", collidableInterfaceCompositeInterface, collidableInterfaceCompositeInterface)
            }
        }
}
JR.defineMethod(AllBinaryCollisionManager.jclass, "jm_collide_3", AllBinaryCollisionManager.jvm_collide_3)



