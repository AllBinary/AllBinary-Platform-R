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
# package org.allbinary.game.configuration.persistance

NullRecordStore.jclass <- JR.newClass("NullRecordStore", function() RecordStore.jclass, function() list(),
    list(), FALSE)
NullRecordStore.jcell_NULL_RECORD_STORE <- NULL
NullRecordStore.jclinitDone <- FALSE
NullRecordStore.jclinit <- function() {
    if (!NullRecordStore.jclinitDone) {
        NullRecordStore.jclinitDone <<- TRUE
        NullRecordStore.jcell_NULL_RECORD_STORE <<- NullRecordStore.jnew_0()
    }
    invisible(NULL)
}
NullRecordStore.jstatic_NULL_RECORD_STORE <- function() { NullRecordStore.jclinit(); NullRecordStore.jcell_NULL_RECORD_STORE }
NullRecordStore.jsetstatic_NULL_RECORD_STORE <- function(jvalue) { NullRecordStore.jclinit(); NullRecordStore.jcell_NULL_RECORD_STORE <<- jvalue; invisible(jvalue) }

NullRecordStore.jfields <- function(this) {
    invisible(NULL)
}
NullRecordStore.jinit_0 <- function(this) {
    RecordStore.jinit_0(this)
    NullRecordStore.jfields(this)
    invisible(this)
}
NullRecordStore.jnew_0 <- function() { this <- JR.newObject(NullRecordStore.jclass); NullRecordStore.jinit_0(this); this }



