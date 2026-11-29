# Generated Code Do Not Modify
# package org.allbinary.game.collision

Collision2DProcessor.jclass <- JR.newClass("Collision2DProcessor", function() CollisionProcessor.jclass, function() list(),
    list(), FALSE)
Collision2DProcessor.jclinitDone <- FALSE
Collision2DProcessor.jclinit <- function() {
    if (!Collision2DProcessor.jclinitDone) {
        Collision2DProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

Collision2DProcessor.jfields <- function(this) {
    invisible(NULL)
}
Collision2DProcessor.jinit_0 <- function(this) {
    CollisionProcessor.jinit_0(this)
    Collision2DProcessor.jfields(this)
    invisible(this)
}
Collision2DProcessor.jnew_0 <- function() { this <- JR.newObject(Collision2DProcessor.jclass); Collision2DProcessor.jinit_0(this); this }

Collision2DProcessor.jvm_isCollision_2 <- function(this, myLayer, myLayer2) {
        if (JR.send(myLayer2, "jm_getXP_0") >= JR.send(myLayer, "jm_getX2_0") || JR.send(myLayer2, "jm_getYP_0") >= JR.send(myLayer, "jm_getY2_0") || JR.send(myLayer2, "jm_getX2_0") <= JR.send(myLayer, "jm_getXP_0") || JR.send(myLayer2, "jm_getY2_0") <= JR.send(myLayer, "jm_getYP_0")) {
            return(FALSE)
        } else {
            return(TRUE)
        }
}
JR.defineMethod(Collision2DProcessor.jclass, "jm_isCollision_2", Collision2DProcessor.jvm_isCollision_2)



