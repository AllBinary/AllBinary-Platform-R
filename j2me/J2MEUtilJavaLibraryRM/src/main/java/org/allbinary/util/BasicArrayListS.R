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
# package org.allbinary.util

BasicArrayListS.jclass <- JR.newClass("BasicArrayListS", function() BasicArrayList.jclass, function() list(),
    list(), FALSE)
BasicArrayListS.jclinitDone <- FALSE
BasicArrayListS.jclinit <- function() {
    if (!BasicArrayListS.jclinitDone) {
        BasicArrayListS.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicArrayListS.jfields <- function(this) {
    invisible(NULL)
}

BasicArrayListS.jinit_1 <- function(this, size) {
        BasicArrayList.jinit_1(this, JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT_ARRAY"))
        BasicArrayListS.jfields(this)
        if (size < 0) {
            JR.throw(IllegalArgumentException.jnew_1(JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Init Size Exception: "), "jm_appendint_1", size))))
        }
        this$objectArray <- JR.newArray(NULL, size)
    invisible(this)
}
BasicArrayListS.jnew_1 <- function(jp1) { this <- JR.newObject(BasicArrayListS.jclass); BasicArrayListS.jinit_1(this, jp1); this }



