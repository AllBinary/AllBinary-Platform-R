# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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
# package org.allbinary.game.layer.capital.event

CapitalEventHandlerFactory.jclass <- JR.newClass("CapitalEventHandlerFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
CapitalEventHandlerFactory.jcell_capitalEventHandlerArray <- NULL
CapitalEventHandlerFactory.jclinitDone <- FALSE
CapitalEventHandlerFactory.jclinit <- function() {
    if (!CapitalEventHandlerFactory.jclinitDone) {
        CapitalEventHandlerFactory.jclinitDone <<- TRUE
        CapitalEventHandlerFactory.jcell_capitalEventHandlerArray <<- JR.newArray(NULL, 10)
        (function() {
        {
            index <- JR.i32(JR.alength(CapitalEventHandlerFactory.jstatic_capitalEventHandlerArray()) - 1)
            while (index >= 0) {
            JR.aset(CapitalEventHandlerFactory.jstatic_capitalEventHandlerArray(), index, CapitalEventHandler.jnew_0())
                index <- JR.i32(index - 1)
            }
        }
        })()
    }
    invisible(NULL)
}
CapitalEventHandlerFactory.jstatic_capitalEventHandlerArray <- function() { CapitalEventHandlerFactory.jclinit(); CapitalEventHandlerFactory.jcell_capitalEventHandlerArray }
CapitalEventHandlerFactory.jsetstatic_capitalEventHandlerArray <- function(jvalue) { CapitalEventHandlerFactory.jclinit(); CapitalEventHandlerFactory.jcell_capitalEventHandlerArray <<- jvalue; invisible(jvalue) }

CapitalEventHandlerFactory.jfields <- function(this) {
    invisible(NULL)
}
CapitalEventHandlerFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CapitalEventHandlerFactory.jfields(this)
    invisible(this)
}
CapitalEventHandlerFactory.jnew_0 <- function() { this <- JR.newObject(CapitalEventHandlerFactory.jclass); CapitalEventHandlerFactory.jinit_0(this); this }

CapitalEventHandlerFactory.jm_getInstance_1 <- function(groupInterface) {
        groupId <- JR.send(groupInterface, "jm_getGroupId_0")
        return(JR.aget(CapitalEventHandlerFactory.jstatic_capitalEventHandlerArray(), groupId))
}

CapitalEventHandlerFactory.jm_removeAll_0 <- function() {
        {
            index <- JR.i32(JR.alength(CapitalEventHandlerFactory.jstatic_capitalEventHandlerArray()) - 1)
            while (index >= 0) {
            JR.send(JR.aget(CapitalEventHandlerFactory.jstatic_capitalEventHandlerArray(), index), "jm_removeAllListeners_0")
                index <- JR.i32(index - 1)
            }
        }
}



