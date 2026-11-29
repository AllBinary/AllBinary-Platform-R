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
# package org.allbinary.android.input.motion

AnalogLocationInputProcessor.jclass <- JR.newClass("AnalogLocationInputProcessor", function() JObject.jclass, function() list(),
    list(), FALSE)
AnalogLocationInputProcessor.jclinitDone <- FALSE
AnalogLocationInputProcessor.jclinit <- function() {
    if (!AnalogLocationInputProcessor.jclinitDone) {
        AnalogLocationInputProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AnalogLocationInputProcessor.jfields <- function(this) {
    invisible(NULL)
}
AnalogLocationInputProcessor.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AnalogLocationInputProcessor.jfields(this)
    invisible(this)
}
AnalogLocationInputProcessor.jnew_0 <- function() { this <- JR.newObject(AnalogLocationInputProcessor.jclass); AnalogLocationInputProcessor.jinit_0(this); this }

AnalogLocationInputProcessor.jvm_process_2 <- function(this, allbinaryLayerManager, analogLocationInput) {
}
JR.defineMethod(AnalogLocationInputProcessor.jclass, "jm_process_2", AnalogLocationInputProcessor.jvm_process_2)



