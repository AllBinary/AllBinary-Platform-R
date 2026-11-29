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

NullRecordFilter.jclass <- JR.newClass("NullRecordFilter", function() JObject.jclass, function() list(RecordFilter.jclass),
    list(), FALSE)
NullRecordFilter.jcell_NULL_RECORD_FILTER <- NULL
NullRecordFilter.jclinitDone <- FALSE
NullRecordFilter.jclinit <- function() {
    if (!NullRecordFilter.jclinitDone) {
        NullRecordFilter.jclinitDone <<- TRUE
        NullRecordFilter.jcell_NULL_RECORD_FILTER <<- NullRecordFilter.jnew_0()
    }
    invisible(NULL)
}
NullRecordFilter.jstatic_NULL_RECORD_FILTER <- function() { NullRecordFilter.jclinit(); NullRecordFilter.jcell_NULL_RECORD_FILTER }
NullRecordFilter.jsetstatic_NULL_RECORD_FILTER <- function(jvalue) { NullRecordFilter.jclinit(); NullRecordFilter.jcell_NULL_RECORD_FILTER <<- jvalue; invisible(jvalue) }

NullRecordFilter.jfields <- function(this) {
    invisible(NULL)
}
NullRecordFilter.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    NullRecordFilter.jfields(this)
    invisible(this)
}
NullRecordFilter.jnew_0 <- function() { this <- JR.newObject(NullRecordFilter.jclass); NullRecordFilter.jinit_0(this); this }

NullRecordFilter.jvm_matches_1 <- function(this, candidate) {
        return(TRUE)
}
JR.defineMethod(NullRecordFilter.jclass, "jm_matches_1", NullRecordFilter.jvm_matches_1)



