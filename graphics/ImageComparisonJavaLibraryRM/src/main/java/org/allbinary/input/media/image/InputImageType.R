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
# package org.allbinary.input.media.image

InputImageType.jclass <- JR.newClass("InputImageType", function() JObject.jclass, function() list(),
    list(name = NULL, index = 0), FALSE)
InputImageType.jcell_hashMap <- NULL
InputImageType.jcell_TYPE_VECTOR <- NULL
InputImageType.jcell_CAPTURE <- NULL
InputImageType.jcell_COMPARISON <- NULL
InputImageType.jcell_MOTION <- NULL
InputImageType.jclinitDone <- FALSE
InputImageType.jclinit <- function() {
    if (!InputImageType.jclinitDone) {
        InputImageType.jclinitDone <<- TRUE
        InputImageType.jcell_hashMap <<- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        InputImageType.jcell_TYPE_VECTOR <<- BasicArrayListD.jnew_0()
        InputImageType.jcell_CAPTURE <<- InputImageType.jnew_2("Capture", 0)
        InputImageType.jcell_COMPARISON <<- InputImageType.jnew_2("Comparison", 1)
        InputImageType.jcell_MOTION <<- InputImageType.jnew_2("Motion", 2)
    }
    invisible(NULL)
}
InputImageType.jstatic_hashMap <- function() { InputImageType.jclinit(); InputImageType.jcell_hashMap }
InputImageType.jsetstatic_hashMap <- function(jvalue) { InputImageType.jclinit(); InputImageType.jcell_hashMap <<- jvalue; invisible(jvalue) }
InputImageType.jstatic_TYPE_VECTOR <- function() { InputImageType.jclinit(); InputImageType.jcell_TYPE_VECTOR }
InputImageType.jsetstatic_TYPE_VECTOR <- function(jvalue) { InputImageType.jclinit(); InputImageType.jcell_TYPE_VECTOR <<- jvalue; invisible(jvalue) }
InputImageType.jstatic_CAPTURE <- function() { InputImageType.jclinit(); InputImageType.jcell_CAPTURE }
InputImageType.jsetstatic_CAPTURE <- function(jvalue) { InputImageType.jclinit(); InputImageType.jcell_CAPTURE <<- jvalue; invisible(jvalue) }
InputImageType.jstatic_COMPARISON <- function() { InputImageType.jclinit(); InputImageType.jcell_COMPARISON }
InputImageType.jsetstatic_COMPARISON <- function(jvalue) { InputImageType.jclinit(); InputImageType.jcell_COMPARISON <<- jvalue; invisible(jvalue) }
InputImageType.jstatic_MOTION <- function() { InputImageType.jclinit(); InputImageType.jcell_MOTION }
InputImageType.jsetstatic_MOTION <- function(jvalue) { InputImageType.jclinit(); InputImageType.jcell_MOTION <<- jvalue; invisible(jvalue) }

InputImageType.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

InputImageType.jinit_2 <- function(this, name, index) {
    JObject.jinit_0(this)
    InputImageType.jfields(this)
        this$name <- name
        this$index <- index
        JR.send(InputImageType.jstatic_TYPE_VECTOR(), "jm_add_1", this)
        JR.send(InputImageType.jstatic_hashMap(), "jm_put_2", JR.send(this, "jm_getName_0"), this)
    invisible(this)
}
InputImageType.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(InputImageType.jclass); InputImageType.jinit_2(this, jp1, jp2); this }

InputImageType.jvm_toString_0 <- function(this) {
        return(JR.concat("ImageType: ", JR.str(JR.send(this, "jm_getName_0"))))
}
JR.defineMethod(InputImageType.jclass, "jm_toString_0", InputImageType.jvm_toString_0)

InputImageType.jvm_getName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(InputImageType.jclass, "jm_getName_0", InputImageType.jvm_getName_0)

InputImageType.jm_getInstance_1 <- function(imageTypeString) {
        return(JR.send(InputImageType.jstatic_hashMap(), "jm_get_1", imageTypeString))
}

InputImageType.jm_getAllAsVector_0 <- function() {
        return(InputImageType.jstatic_TYPE_VECTOR())
}

InputImageType.jvm_getIndex_0 <- function(this) {
        return(this$index)
}
JR.defineMethod(InputImageType.jclass, "jm_getIndex_0", InputImageType.jvm_getIndex_0)



