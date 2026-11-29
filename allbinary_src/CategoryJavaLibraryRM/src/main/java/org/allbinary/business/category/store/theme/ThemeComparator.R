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
# package org.allbinary.business.category.store.theme

ThemeComparator.jclass <- JR.newClass("ThemeComparator", function() JObject.jclass, function() list(Comparator.jclass),
    list(), FALSE)
ThemeComparator.jclinitDone <- FALSE
ThemeComparator.jclinit <- function() {
    if (!ThemeComparator.jclinitDone) {
        ThemeComparator.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ThemeComparator.jfields <- function(this) {
    invisible(NULL)
}

ThemeComparator.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ThemeComparator.jfields(this)
    invisible(this)
}
ThemeComparator.jnew_0 <- function() { this <- JR.newObject(ThemeComparator.jclass); ThemeComparator.jinit_0(this); this }

ThemeComparator.jvm_compare_2 <- function(this, anyType, object2) {
        string <- anyType
        string2 <- object2
        return(JR.compareTo(string, string2))
}
JR.defineMethod(ThemeComparator.jclass, "jm_compare_2", ThemeComparator.jvm_compare_2)



