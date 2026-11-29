# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.graphics.displayable.screen

DisplayPointScalar.jclass <- JR.newClass("DisplayPointScalar", function() JObject.jclass, function() list(),
    list(), FALSE)
DisplayPointScalar.jcell_instance <- NULL
DisplayPointScalar.jclinitDone <- FALSE
DisplayPointScalar.jclinit <- function() {
    if (!DisplayPointScalar.jclinitDone) {
        DisplayPointScalar.jclinitDone <<- TRUE
        DisplayPointScalar.jcell_instance <<- DisplayPointScalar.jnew_0()
    }
    invisible(NULL)
}
DisplayPointScalar.jstatic_instance <- function() { DisplayPointScalar.jclinit(); DisplayPointScalar.jcell_instance }
DisplayPointScalar.jsetstatic_instance <- function(jvalue) { DisplayPointScalar.jclinit(); DisplayPointScalar.jcell_instance <<- jvalue; invisible(jvalue) }

DisplayPointScalar.jfields <- function(this) {
    invisible(NULL)
}

DisplayPointScalar.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    DisplayPointScalar.jfields(this)
    invisible(this)
}
DisplayPointScalar.jnew_0 <- function() { this <- JR.newObject(DisplayPointScalar.jclass); DisplayPointScalar.jinit_0(this); this }

DisplayPointScalar.jm_getInstance_0 <- function() {
        return(DisplayPointScalar.jstatic_instance())
}

DisplayPointScalar.jvm_processX_1 <- function(this, value) {
        return(value)
}
JR.defineMethod(DisplayPointScalar.jclass, "jm_processX_1", DisplayPointScalar.jvm_processX_1)

DisplayPointScalar.jvm_processY_1 <- function(this, value) {
        return(value)
}
JR.defineMethod(DisplayPointScalar.jclass, "jm_processY_1", DisplayPointScalar.jvm_processY_1)

DisplayPointScalar.jvm_process_1 <- function(this, point) {
        return(point)
}
JR.defineMethod(DisplayPointScalar.jclass, "jm_process_1", DisplayPointScalar.jvm_process_1)



