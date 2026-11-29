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

MainFeatureFactory.jclass <- JR.newClass("MainFeatureFactory", function() JObject.jclass, function() list(),
    list(FULL_SCREEN = NULL, TITLE_BAR = NULL, STATIC = NULL, LOAD_ONDEMAND = NULL, LOAD_ALL = NULL), FALSE)
MainFeatureFactory.jcell_instance <- NULL
MainFeatureFactory.jclinitDone <- FALSE
MainFeatureFactory.jclinit <- function() {
    if (!MainFeatureFactory.jclinitDone) {
        MainFeatureFactory.jclinitDone <<- TRUE
        MainFeatureFactory.jcell_instance <<- MainFeatureFactory.jnew_0()
    }
    invisible(NULL)
}
MainFeatureFactory.jstatic_instance <- function() { MainFeatureFactory.jclinit(); MainFeatureFactory.jcell_instance }
MainFeatureFactory.jsetstatic_instance <- function(jvalue) { MainFeatureFactory.jclinit(); MainFeatureFactory.jcell_instance <<- jvalue; invisible(jvalue) }

MainFeatureFactory.jfields <- function(this) {
    this$FULL_SCREEN <- Feature.jnew_1("Full Screen")
    this$TITLE_BAR <- Feature.jnew_1("Title Bar")
    this$STATIC <- Feature.jnew_1("Static Dependent Feature")
    this$LOAD_ONDEMAND <- Feature.jnew_1("Load OnDemand")
    this$LOAD_ALL <- Feature.jnew_1("Load All")
    invisible(NULL)
}
MainFeatureFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    MainFeatureFactory.jfields(this)
    invisible(this)
}
MainFeatureFactory.jnew_0 <- function() { this <- JR.newObject(MainFeatureFactory.jclass); MainFeatureFactory.jinit_0(this); this }

MainFeatureFactory.jm_getInstance_0 <- function() {
        return(MainFeatureFactory.jstatic_instance())
}



