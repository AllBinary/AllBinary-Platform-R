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
# package org.allbinary.util

ImmutableBasicArrayList.jclass <- JR.newClass("ImmutableBasicArrayList", function() BasicArrayListS.jclass, function() list(),
    list(name = NULL), FALSE)
ImmutableBasicArrayList.jclinitDone <- FALSE
ImmutableBasicArrayList.jclinit <- function() {
    if (!ImmutableBasicArrayList.jclinitDone) {
        ImmutableBasicArrayList.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ImmutableBasicArrayList.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

ImmutableBasicArrayList.jinit_2 <- function(this, name, size) {
        BasicArrayListS.jinit_1(this, size)
        ImmutableBasicArrayList.jfields(this)
        this$name <- name
    invisible(this)
}
ImmutableBasicArrayList.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(ImmutableBasicArrayList.jclass); ImmutableBasicArrayList.jinit_2(this, jp1, jp2); this }

ImmutableBasicArrayList.jvm_add_1 <- function(this, e) {
        ForcedLogUtil.jm_log_2(this$name, this)
        return(TRUE)
}
JR.defineMethod(ImmutableBasicArrayList.jclass, "jm_add_1", ImmutableBasicArrayList.jvm_add_1)

ImmutableBasicArrayList.jvm_addAt_2 <- function(this, index, element) {
        ForcedLogUtil.jm_log_2(this$name, this)
}
JR.defineMethod(ImmutableBasicArrayList.jclass, "jm_addAt_2", ImmutableBasicArrayList.jvm_addAt_2)

ImmutableBasicArrayList.jvm_toString_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(ImmutableBasicArrayList.jclass, "jm_toString_0", ImmutableBasicArrayList.jvm_toString_0)



