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
# package org.allbinary.game.collision

CollidableInterface.jclass <- JR.newClass("CollidableInterface", function() NULL, function() list(NamedInterface.jclass),
    list(), TRUE)
CollidableInterface.jclinitDone <- FALSE
CollidableInterface.jclinit <- function() {
    if (!CollidableInterface.jclinitDone) {
        CollidableInterface.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
JR.declareMethod(CollidableInterface.jclass, "jm_isCollidable_1")
JR.declareMethod(CollidableInterface.jclass, "jm_isCollision_2")
JR.declareMethod(CollidableInterface.jclass, "jm_collide_2")
JR.declareMethod(CollidableInterface.jclass, "jm_getCollisionTypeWith_1")



