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
# package org.allbinary

AndroidUtil.jclass <- JR.newClass("AndroidUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
AndroidUtil.jclinitDone <- FALSE
AndroidUtil.jclinit <- function() {
    if (!AndroidUtil.jclinitDone) {
        AndroidUtil.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AndroidUtil.jfields <- function(this) {
    invisible(NULL)
}

AndroidUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AndroidUtil.jfields(this)
    invisible(this)
}
AndroidUtil.jnew_0 <- function() { this <- JR.newObject(AndroidUtil.jclass); AndroidUtil.jinit_0(this); this }

AndroidUtil.jm_isMemoryRestrictive_0 <- function() {
        return(FALSE)
}

AndroidUtil.jm_isAndroid_0 <- function() {
        return(FALSE)
}



