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
# package org.allbinary.logic.visual.transform.template.customizer.bodies

BodyData.jclass <- JR.newClass("BodyData", function() JObject.jclass, function() list(),
    list(NAME = NULL, VIEWNAMEKEY = NULL, MIN = 0), FALSE)
BodyData.jcell_instance <- NULL
BodyData.jclinitDone <- FALSE
BodyData.jclinit <- function() {
    if (!BodyData.jclinitDone) {
        BodyData.jclinitDone <<- TRUE
        BodyData.jcell_instance <<- BodyData.jnew_0()
    }
    invisible(NULL)
}
BodyData.jstatic_instance <- function() { BodyData.jclinit(); BodyData.jcell_instance }
BodyData.jsetstatic_instance <- function(jvalue) { BodyData.jclinit(); BodyData.jcell_instance <<- jvalue; invisible(jvalue) }

BodyData.jfields <- function(this) {
    this$NAME <- "BODY_NAME"
    this$VIEWNAMEKEY <- "Body"
    this$MIN <- 0
    invisible(NULL)
}

BodyData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BodyData.jfields(this)
    invisible(this)
}
BodyData.jnew_0 <- function() { this <- JR.newObject(BodyData.jclass); BodyData.jinit_0(this); this }

BodyData.jm_getInstance_0 <- function() {
        return(BodyData.jstatic_instance())
}



