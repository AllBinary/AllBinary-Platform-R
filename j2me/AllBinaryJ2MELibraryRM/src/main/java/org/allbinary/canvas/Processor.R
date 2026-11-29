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
# package org.allbinary.canvas

Processor.jclass <- JR.newClass("Processor", function() JObject.jclass, function() list(),
    list(), FALSE)
Processor.jcell_SINGLETON <- NULL
Processor.jclinitDone <- FALSE
Processor.jclinit <- function() {
    if (!Processor.jclinitDone) {
        Processor.jclinitDone <<- TRUE
        Processor.jcell_SINGLETON <<- Processor.jnew_0()
    }
    invisible(NULL)
}
Processor.jstatic_SINGLETON <- function() { Processor.jclinit(); Processor.jcell_SINGLETON }
Processor.jsetstatic_SINGLETON <- function(jvalue) { Processor.jclinit(); Processor.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

Processor.jfields <- function(this) {
    invisible(NULL)
}
Processor.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    Processor.jfields(this)
    invisible(this)
}
Processor.jnew_0 <- function() { this <- JR.newObject(Processor.jclass); Processor.jinit_0(this); this }

Processor.jm_getInstance_0 <- function() {
        return(Processor.jstatic_SINGLETON())
}

Processor.jvm_process_0 <- function(this) {
}
JR.defineMethod(Processor.jclass, "jm_process_0", Processor.jvm_process_0)

Processor.jvm_processt_1 <- function(this, timeDelta) {
}
JR.defineMethod(Processor.jclass, "jm_processt_1", Processor.jvm_processt_1)



