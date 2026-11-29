# Generated Code Do Not Modify
# package org.allbinary.game

BasicGameInfoFactory.jclass <- JR.newClass("BasicGameInfoFactory", function() JObject.jclass, function() list(),
    list(currentReleaseIndex = 0, currentDestroyIndex = 0, total = 0), FALSE)
BasicGameInfoFactory.jcell_SINGLETON <- NULL
BasicGameInfoFactory.jclinitDone <- FALSE
BasicGameInfoFactory.jclinit <- function() {
    if (!BasicGameInfoFactory.jclinitDone) {
        BasicGameInfoFactory.jclinitDone <<- TRUE
        BasicGameInfoFactory.jcell_SINGLETON <<- BasicGameInfoFactory.jnew_0()
    }
    invisible(NULL)
}
BasicGameInfoFactory.jstatic_SINGLETON <- function() { BasicGameInfoFactory.jclinit(); BasicGameInfoFactory.jcell_SINGLETON }
BasicGameInfoFactory.jsetstatic_SINGLETON <- function(jvalue) { BasicGameInfoFactory.jclinit(); BasicGameInfoFactory.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

BasicGameInfoFactory.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

BasicGameInfoFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BasicGameInfoFactory.jfields(this)
    invisible(this)
}
BasicGameInfoFactory.jnew_0 <- function() { this <- JR.newObject(BasicGameInfoFactory.jclass); BasicGameInfoFactory.jinit_0(this); this }

BasicGameInfoFactory.jm_getInstance_0 <- function() {
        return(BasicGameInfoFactory.jstatic_SINGLETON())
}

BasicGameInfoFactory.jvm_init_1 <- function(this, total) {
        this$currentReleaseIndex <- 0
        this$currentDestroyIndex <- 0
        this$total <- total
}
JR.defineMethod(BasicGameInfoFactory.jclass, "jm_init_1", BasicGameInfoFactory.jvm_init_1)

BasicGameInfoFactory.jvm_isPeaked_0 <- function(this) {
        if (this$currentDestroyIndex >= this$total) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(BasicGameInfoFactory.jclass, "jm_isPeaked_0", BasicGameInfoFactory.jvm_isPeaked_0)

BasicGameInfoFactory.jvm_howManyLeft_0 <- function(this) {
        return(JR.i32(this$total - this$currentDestroyIndex))
}
JR.defineMethod(BasicGameInfoFactory.jclass, "jm_howManyLeft_0", BasicGameInfoFactory.jvm_howManyLeft_0)



