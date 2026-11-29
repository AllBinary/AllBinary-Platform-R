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

NullRecordComparator.jclass <- JR.newClass("NullRecordComparator", function() JObject.jclass, function() list(RecordComparator.jclass),
    list(), FALSE)
NullRecordComparator.jcell_NULL_RECORD_COMPARATOR <- NULL
NullRecordComparator.jclinitDone <- FALSE
NullRecordComparator.jclinit <- function() {
    if (!NullRecordComparator.jclinitDone) {
        NullRecordComparator.jclinitDone <<- TRUE
        NullRecordComparator.jcell_NULL_RECORD_COMPARATOR <<- NullRecordComparator.jnew_0()
    }
    invisible(NULL)
}
NullRecordComparator.jstatic_NULL_RECORD_COMPARATOR <- function() { NullRecordComparator.jclinit(); NullRecordComparator.jcell_NULL_RECORD_COMPARATOR }
NullRecordComparator.jsetstatic_NULL_RECORD_COMPARATOR <- function(jvalue) { NullRecordComparator.jclinit(); NullRecordComparator.jcell_NULL_RECORD_COMPARATOR <<- jvalue; invisible(jvalue) }

NullRecordComparator.jfields <- function(this) {
    invisible(NULL)
}
NullRecordComparator.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    NullRecordComparator.jfields(this)
    invisible(this)
}
NullRecordComparator.jnew_0 <- function() { this <- JR.newObject(NullRecordComparator.jclass); NullRecordComparator.jinit_0(this); this }

NullRecordComparator.jvm_compare_2 <- function(this, rec1, rec2) {
        return(0)
}
JR.defineMethod(NullRecordComparator.jclass, "jm_compare_2", NullRecordComparator.jvm_compare_2)



