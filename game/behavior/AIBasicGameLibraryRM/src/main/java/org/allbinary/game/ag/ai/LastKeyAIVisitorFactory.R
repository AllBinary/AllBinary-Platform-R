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

LastKeyAIVisitorFactory.jclass <- JR.newClass("LastKeyAIVisitorFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
LastKeyAIVisitorFactory.jcell_instance <- NULL
LastKeyAIVisitorFactory.jclinitDone <- FALSE
LastKeyAIVisitorFactory.jclinit <- function() {
    if (!LastKeyAIVisitorFactory.jclinitDone) {
        LastKeyAIVisitorFactory.jclinitDone <<- TRUE
        LastKeyAIVisitorFactory.jcell_instance <<- LastKeyAIVisitor.jnew_0()
    }
    invisible(NULL)
}
LastKeyAIVisitorFactory.jstatic_instance <- function() { LastKeyAIVisitorFactory.jclinit(); LastKeyAIVisitorFactory.jcell_instance }
LastKeyAIVisitorFactory.jsetstatic_instance <- function(jvalue) { LastKeyAIVisitorFactory.jclinit(); LastKeyAIVisitorFactory.jcell_instance <<- jvalue; invisible(jvalue) }

LastKeyAIVisitorFactory.jfields <- function(this) {
    invisible(NULL)
}
LastKeyAIVisitorFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LastKeyAIVisitorFactory.jfields(this)
    invisible(this)
}
LastKeyAIVisitorFactory.jnew_0 <- function() { this <- JR.newObject(LastKeyAIVisitorFactory.jclass); LastKeyAIVisitorFactory.jinit_0(this); this }

LastKeyAIVisitorFactory.jm_getInstance_0 <- function() {
        return(LastKeyAIVisitorFactory.jstatic_instance())
}



