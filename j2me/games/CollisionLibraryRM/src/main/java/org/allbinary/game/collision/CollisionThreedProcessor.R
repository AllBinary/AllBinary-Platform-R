# Generated Code Do Not Modify
# package org.allbinary.game.collision

CollisionThreedProcessor.jclass <- JR.newClass("CollisionThreedProcessor", function() CollisionProcessor.jclass, function() list(),
    list(), FALSE)
CollisionThreedProcessor.jclinitDone <- FALSE
CollisionThreedProcessor.jclinit <- function() {
    if (!CollisionThreedProcessor.jclinitDone) {
        CollisionThreedProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CollisionThreedProcessor.jfields <- function(this) {
    invisible(NULL)
}
CollisionThreedProcessor.jinit_0 <- function(this) {
    CollisionProcessor.jinit_0(this)
    CollisionThreedProcessor.jfields(this)
    invisible(this)
}
CollisionThreedProcessor.jnew_0 <- function() { this <- JR.newObject(CollisionThreedProcessor.jclass); CollisionThreedProcessor.jinit_0(this); this }

CollisionThreedProcessor.jvm_isCollision_2 <- function(this, myLayer, myLayer2) {
        if (JR.send(myLayer2, "jm_getXP_0") >= JR.send(myLayer, "jm_getX2_0") || JR.send(myLayer2, "jm_getYP_0") >= JR.send(myLayer, "jm_getY2_0") || JR.send(myLayer2, "jm_getX2_0") <= JR.send(myLayer, "jm_getXP_0") || JR.send(myLayer2, "jm_getY2_0") <= JR.send(myLayer, "jm_getYP_0") || JR.send(myLayer2, "jm_getZP_0") < JR.send(myLayer, "jm_getZ2_0") || JR.send(myLayer2, "jm_getZ2_0") > JR.send(myLayer, "jm_getZP_0")) {
            return(FALSE)
        } else {
            return(TRUE)
        }
}
JR.defineMethod(CollisionThreedProcessor.jclass, "jm_isCollision_2", CollisionThreedProcessor.jvm_isCollision_2)



