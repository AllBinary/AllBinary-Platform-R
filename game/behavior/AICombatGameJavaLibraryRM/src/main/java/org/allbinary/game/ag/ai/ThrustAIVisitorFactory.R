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
# package org.allbinary.game.ag.ai

ThrustAIVisitorFactory.jclass <- JR.newClass("ThrustAIVisitorFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
ThrustAIVisitorFactory.jcell_instance <- NULL
ThrustAIVisitorFactory.jclinitDone <- FALSE
ThrustAIVisitorFactory.jclinit <- function() {
    if (!ThrustAIVisitorFactory.jclinitDone) {
        ThrustAIVisitorFactory.jclinitDone <<- TRUE
        ThrustAIVisitorFactory.jcell_instance <<- ThrustAIVisitor.jnew_0()
    }
    invisible(NULL)
}
ThrustAIVisitorFactory.jstatic_instance <- function() { ThrustAIVisitorFactory.jclinit(); ThrustAIVisitorFactory.jcell_instance }
ThrustAIVisitorFactory.jsetstatic_instance <- function(jvalue) { ThrustAIVisitorFactory.jclinit(); ThrustAIVisitorFactory.jcell_instance <<- jvalue; invisible(jvalue) }

ThrustAIVisitorFactory.jfields <- function(this) {
    invisible(NULL)
}
ThrustAIVisitorFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ThrustAIVisitorFactory.jfields(this)
    invisible(this)
}
ThrustAIVisitorFactory.jnew_0 <- function() { this <- JR.newObject(ThrustAIVisitorFactory.jclass); ThrustAIVisitorFactory.jinit_0(this); this }

ThrustAIVisitorFactory.jm_getInstance_0 <- function() {
        return(ThrustAIVisitorFactory.jstatic_instance())
}



