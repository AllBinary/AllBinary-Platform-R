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
# package org.allbinary.audio

AudioContentTypeData.jclass <- JR.newClass("AudioContentTypeData", function() JObject.jclass, function() list(),
    list(name = NULL), FALSE)
AudioContentTypeData.jclinitDone <- FALSE
AudioContentTypeData.jclinit <- function() {
    if (!AudioContentTypeData.jclinitDone) {
        AudioContentTypeData.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AudioContentTypeData.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

AudioContentTypeData.jinit_1 <- function(this, name) {
    JObject.jinit_0(this)
    AudioContentTypeData.jfields(this)
        this$name <- name
    invisible(this)
}
AudioContentTypeData.jnew_1 <- function(jp1) { this <- JR.newObject(AudioContentTypeData.jclass); AudioContentTypeData.jinit_1(this, jp1); this }

AudioContentTypeData.jvm_getName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(AudioContentTypeData.jclass, "jm_getName_0", AudioContentTypeData.jvm_getName_0)



