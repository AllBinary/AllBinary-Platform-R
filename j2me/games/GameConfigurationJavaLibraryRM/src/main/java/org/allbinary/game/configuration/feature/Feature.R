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
# package org.allbinary.game.configuration.feature

Feature.jclass <- JR.newClass("Feature", function() JObject.jclass, function() list(),
    list(name = NULL), FALSE)
Feature.jcell_hashtable <- NULL
Feature.jclinitDone <- FALSE
Feature.jclinit <- function() {
    if (!Feature.jclinitDone) {
        Feature.jclinitDone <<- TRUE
        Feature.jcell_hashtable <<- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashtable_0")
    }
    invisible(NULL)
}
Feature.jstatic_hashtable <- function() { Feature.jclinit(); Feature.jcell_hashtable }
Feature.jsetstatic_hashtable <- function(jvalue) { Feature.jclinit(); Feature.jcell_hashtable <<- jvalue; invisible(jvalue) }

Feature.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

Feature.jinit_1 <- function(this, name) {
    JObject.jinit_0(this)
    Feature.jfields(this)
        this$name <- name
        Feature.jm_add_2(name, this)
        JR.send(ChangedGameFeatureListener.jm_getInstance_0(), "jm_add_1", this)
    invisible(this)
}
Feature.jnew_1 <- function(jp1) { this <- JR.newObject(Feature.jclass); Feature.jinit_1(this, jp1); this }

Feature.jm_getInstance_1 <- function(name) {
        return(JR.send(Feature.jstatic_hashtable(), "jm_get_1", name))
}

Feature.jm_add_2 <- function(name, gameFeature) {
        JR.send(Feature.jstatic_hashtable(), "jm_put_2", name, gameFeature)
}

Feature.jvm_toString_0 <- function(this) {
        return(JR.send(this, "jm_getName_0"))
}
JR.defineMethod(Feature.jclass, "jm_toString_0", Feature.jvm_toString_0)

Feature.jvm_getName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(Feature.jclass, "jm_getName_0", Feature.jvm_getName_0)



