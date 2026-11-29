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
# package org.allbinary

ThreedResources.jclass <- JR.newClass("ThreedResources", function() JObject.jclass, function() list(),
    list(), FALSE)
ThreedResources.jcell_threedResources <- NULL
ThreedResources.jclinitDone <- FALSE
ThreedResources.jclinit <- function() {
    if (!ThreedResources.jclinitDone) {
        ThreedResources.jclinitDone <<- TRUE
        ThreedResources.jcell_threedResources <<- ThreedResources.jnew_0()
    }
    invisible(NULL)
}
ThreedResources.jstatic_threedResources <- function() { ThreedResources.jclinit(); ThreedResources.jcell_threedResources }
ThreedResources.jsetstatic_threedResources <- function(jvalue) { ThreedResources.jclinit(); ThreedResources.jcell_threedResources <<- jvalue; invisible(jvalue) }

ThreedResources.jfields <- function(this) {
    invisible(NULL)
}
ThreedResources.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ThreedResources.jfields(this)
    invisible(this)
}
ThreedResources.jnew_0 <- function() { this <- JR.newObject(ThreedResources.jclass); ThreedResources.jinit_0(this); this }

ThreedResources.jm_getThreedResources_0 <- function() {
        return(ThreedResources.jstatic_threedResources())
}

ThreedResources.jvm_add_0 <- function(this) {
}
JR.defineMethod(ThreedResources.jclass, "jm_add_0", ThreedResources.jvm_add_0)



