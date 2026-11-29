# Generated Code Do Not Modify
# package org.allbinary.business.advertisement

GameAdStateFactory.jclass <- JR.newClass("GameAdStateFactory", function() JObject.jclass, function() list(GameAdStateFactoryInterface.jclass),
    list(gameAdStateArray = NULL, gameAdState = NULL), FALSE)
GameAdStateFactory.jcell_instance <- NULL
GameAdStateFactory.jclinitDone <- FALSE
GameAdStateFactory.jclinit <- function() {
    if (!GameAdStateFactory.jclinitDone) {
        GameAdStateFactory.jclinitDone <<- TRUE
        GameAdStateFactory.jcell_instance <<- GameAdStateFactory.jnew_0()
    }
    invisible(NULL)
}
GameAdStateFactory.jstatic_instance <- function() { GameAdStateFactory.jclinit(); GameAdStateFactory.jcell_instance }
GameAdStateFactory.jsetstatic_instance <- function(jvalue) { GameAdStateFactory.jclinit(); GameAdStateFactory.jcell_instance <<- jvalue; invisible(jvalue) }

GameAdStateFactory.jfields <- function(this) {
    this$gameAdStateArray <- JR.arrayOf(list(), GameAdState.jnew_1(AppNameLicensingAdConfiguration.jnew_0()))
    this$gameAdState <- JR.aget(this$gameAdStateArray, 0)
    invisible(NULL)
}
GameAdStateFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GameAdStateFactory.jfields(this)
    invisible(this)
}
GameAdStateFactory.jnew_0 <- function() { this <- JR.newObject(GameAdStateFactory.jclass); GameAdStateFactory.jinit_0(this); this }

GameAdStateFactory.jm_getInstance_0 <- function() {
        return(GameAdStateFactory.jstatic_instance())
}

GameAdStateFactory.jvm_getCurrentInstance_0 <- function(this) {
        return(this$gameAdState)
}
JR.defineMethod(GameAdStateFactory.jclass, "jm_getCurrentInstance_0", GameAdStateFactory.jvm_getCurrentInstance_0)

GameAdStateFactory.jvm_getInstanceForApp_1 <- function(this, softwareInformation) {
        this$gameAdState <- JR.aget(this$gameAdStateArray, 0)
        return(JR.aget(this$gameAdStateArray, 0))
}
JR.defineMethod(GameAdStateFactory.jclass, "jm_getInstanceForApp_1", GameAdStateFactory.jvm_getInstanceForApp_1)

GameAdStateFactory.jvm_isEnabled_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(GameAdStateFactory.jclass, "jm_isEnabled_0", GameAdStateFactory.jvm_isEnabled_0)



