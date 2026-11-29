# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.android

NullParcelable.jclass <- JR.newClass("NullParcelable", function() JObject.jclass, function() list(Parcelable.jclass),
    list(), FALSE)
NullParcelable.jcell_NULL_PARCELABLE <- NULL
NullParcelable.jclinitDone <- FALSE
NullParcelable.jclinit <- function() {
    if (!NullParcelable.jclinitDone) {
        NullParcelable.jclinitDone <<- TRUE
        NullParcelable.jcell_NULL_PARCELABLE <<- NullParcelable.jnew_0()
    }
    invisible(NULL)
}
NullParcelable.jstatic_NULL_PARCELABLE <- function() { NullParcelable.jclinit(); NullParcelable.jcell_NULL_PARCELABLE }
NullParcelable.jsetstatic_NULL_PARCELABLE <- function(jvalue) { NullParcelable.jclinit(); NullParcelable.jcell_NULL_PARCELABLE <<- jvalue; invisible(jvalue) }

NullParcelable.jfields <- function(this) {
    invisible(NULL)
}
NullParcelable.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    NullParcelable.jfields(this)
    invisible(this)
}
NullParcelable.jnew_0 <- function() { this <- JR.newObject(NullParcelable.jclass); NullParcelable.jinit_0(this); this }

NullParcelable.jvm_describeContents_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(NullParcelable.jclass, "jm_describeContents_0", NullParcelable.jvm_describeContents_0)

NullParcelable.jvm_writeToParcel_2 <- function(this, dest, flags) {
}
JR.defineMethod(NullParcelable.jclass, "jm_writeToParcel_2", NullParcelable.jvm_writeToParcel_2)



