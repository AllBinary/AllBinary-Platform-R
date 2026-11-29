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
# package org.allbinary.logic.control.sort

StringComparator.jclass <- JR.newClass("StringComparator", function() JObject.jclass, function() list(Comparator.jclass),
    list(), FALSE)
StringComparator.jclinitDone <- FALSE
StringComparator.jclinit <- function() {
    if (!StringComparator.jclinitDone) {
        StringComparator.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

StringComparator.jfields <- function(this) {
    invisible(NULL)
}

StringComparator.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    StringComparator.jfields(this)
    invisible(this)
}
StringComparator.jnew_0 <- function() { this <- JR.newObject(StringComparator.jclass); StringComparator.jinit_0(this); this }

StringComparator.jvm_compare_2 <- function(this, anyType, object2) {
        string <- anyType
        string2 <- object2
        return(JR.compareTo(string, string2))
}
JR.defineMethod(StringComparator.jclass, "jm_compare_2", StringComparator.jvm_compare_2)



