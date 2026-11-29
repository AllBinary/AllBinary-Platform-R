# Generated Code Do Not Modify
# package org.allbinary.game.configuration.feature

MultiPlayerGameFeatureFactory.jclass <- JR.newClass("MultiPlayerGameFeatureFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
MultiPlayerGameFeatureFactory.jcell_instance <- NULL
MultiPlayerGameFeatureFactory.jclinitDone <- FALSE
MultiPlayerGameFeatureFactory.jclinit <- function() {
    if (!MultiPlayerGameFeatureFactory.jclinitDone) {
        MultiPlayerGameFeatureFactory.jclinitDone <<- TRUE
        MultiPlayerGameFeatureFactory.jcell_instance <<- MultiPlayerGameFeatureFactory.jnew_0()
    }
    invisible(NULL)
}
MultiPlayerGameFeatureFactory.jstatic_instance <- function() { MultiPlayerGameFeatureFactory.jclinit(); MultiPlayerGameFeatureFactory.jcell_instance }
MultiPlayerGameFeatureFactory.jsetstatic_instance <- function(jvalue) { MultiPlayerGameFeatureFactory.jclinit(); MultiPlayerGameFeatureFactory.jcell_instance <<- jvalue; invisible(jvalue) }

MultiPlayerGameFeatureFactory.jfields <- function(this) {
    invisible(NULL)
}

MultiPlayerGameFeatureFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    MultiPlayerGameFeatureFactory.jfields(this)
    invisible(this)
}
MultiPlayerGameFeatureFactory.jnew_0 <- function() { this <- JR.newObject(MultiPlayerGameFeatureFactory.jclass); MultiPlayerGameFeatureFactory.jinit_0(this); this }

MultiPlayerGameFeatureFactory.jm_getInstance_0 <- function() {
        return(MultiPlayerGameFeatureFactory.jstatic_instance())
}

MultiPlayerGameFeatureFactory.jvm_addCommands_1 <- function(this, anyType) {
        gameCommandsFactory <- GameCommandsFactory.jm_getInstance_0()
        canvas <- anyType
        JR.send(canvas, "jm_addCommand_1", JR.get(gameCommandsFactory, "QUIT_COMMAND"))
}
JR.defineMethod(MultiPlayerGameFeatureFactory.jclass, "jm_addCommands_1", MultiPlayerGameFeatureFactory.jvm_addCommands_1)



