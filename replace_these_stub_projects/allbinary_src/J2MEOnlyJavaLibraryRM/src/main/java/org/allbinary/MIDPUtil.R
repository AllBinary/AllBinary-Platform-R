#
# AllBinary Open License Version 1
# Copyright (c) 2026 AllBinary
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

#like microemu-playn, so the languages without overloading can be generated. J2ME uses the MIDP overloads.
MIDPUtil.jclass <- JR.newClass("MIDPUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
MIDPUtil.jcell_instance <- NULL
MIDPUtil.jclinitDone <- FALSE
MIDPUtil.jclinit <- function() {
    if (!MIDPUtil.jclinitDone) {
        MIDPUtil.jclinitDone <<- TRUE
        MIDPUtil.jcell_instance <<- MIDPUtil.jnew_0()
    }
    invisible(NULL)
}
MIDPUtil.jstatic_instance <- function() { MIDPUtil.jclinit(); MIDPUtil.jcell_instance }
MIDPUtil.jsetstatic_instance <- function(jvalue) { MIDPUtil.jclinit(); MIDPUtil.jcell_instance <<- jvalue; invisible(jvalue) }

MIDPUtil.jfields <- function(this) {
    invisible(NULL)
}
MIDPUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    MIDPUtil.jfields(this)
    invisible(this)
}
MIDPUtil.jnew_0 <- function() { this <- JR.newObject(MIDPUtil.jclass); MIDPUtil.jinit_0(this); this }

MIDPUtil.jm_getInstance_0 <- function() {
        return(MIDPUtil.jstatic_instance())
}

MIDPUtil.jvm_createImageWH_2 <- function(this, width, height) {
        return(Image.jm_createImageWH_2(width, height))
}
JR.defineMethod(MIDPUtil.jclass, "jm_createImageWH_2", MIDPUtil.jvm_createImageWH_2)

MIDPUtil.jvm_createImageFromByteArray_3 <- function(this, imageData, imageOffset, imageLength) {
        return(Image.jm_createImageFromByteArray_3(imageData, imageOffset, imageLength))
}
JR.defineMethod(MIDPUtil.jclass, "jm_createImageFromByteArray_3", MIDPUtil.jvm_createImageFromByteArray_3)

MIDPUtil.jvm_createImageFromInputStream_1 <- function(this, inputStream) {
        return(Image.jm_createImageFromInputStream_1(inputStream))
}
JR.defineMethod(MIDPUtil.jclass, "jm_createImageFromInputStream_1", MIDPUtil.jvm_createImageFromInputStream_1)

MIDPUtil.jvm_createPlayerFromInputStream_2 <- function(this, inputStream, type) {
        return(Manager.jm_createPlayerFromInputStream_2(inputStream, type))
}
JR.defineMethod(MIDPUtil.jclass, "jm_createPlayerFromInputStream_2", MIDPUtil.jvm_createPlayerFromInputStream_2)

MIDPUtil.jvm_appendItem_2 <- function(this, form, item) {
        return(JR.send(form, "jm_append_1", item))
}
JR.defineMethod(MIDPUtil.jclass, "jm_appendItem_2", MIDPUtil.jvm_appendItem_2)



