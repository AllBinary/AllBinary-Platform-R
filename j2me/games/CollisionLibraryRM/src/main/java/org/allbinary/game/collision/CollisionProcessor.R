# Generated Code Do Not Modify
# package org.allbinary.game.collision

CollisionProcessor.jclass <- JR.newClass("CollisionProcessor", function() JObject.jclass, function() list(),
    list(), FALSE)
CollisionProcessor.jclinitDone <- FALSE
CollisionProcessor.jclinit <- function() {
    if (!CollisionProcessor.jclinitDone) {
        CollisionProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CollisionProcessor.jfields <- function(this) {
    invisible(NULL)
}
CollisionProcessor.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CollisionProcessor.jfields(this)
    invisible(this)
}
CollisionProcessor.jnew_0 <- function() { this <- JR.newObject(CollisionProcessor.jclass); CollisionProcessor.jinit_0(this); this }

CollisionProcessor.jvm_isCollision_2 <- function(this, myLayer, myLayer2) {
        return(FALSE)
}
JR.defineMethod(CollisionProcessor.jclass, "jm_isCollision_2", CollisionProcessor.jvm_isCollision_2)



