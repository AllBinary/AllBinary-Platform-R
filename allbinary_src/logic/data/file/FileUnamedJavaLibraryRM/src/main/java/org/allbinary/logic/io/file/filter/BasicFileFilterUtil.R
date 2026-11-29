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
# package org.allbinary.logic.io.file.filter

BasicFileFilterUtil.jclass <- JR.newClass("BasicFileFilterUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
BasicFileFilterUtil.jclinitDone <- FALSE
BasicFileFilterUtil.jclinit <- function() {
    if (!BasicFileFilterUtil.jclinitDone) {
        BasicFileFilterUtil.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicFileFilterUtil.jfields <- function(this) {
    invisible(NULL)
}

BasicFileFilterUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BasicFileFilterUtil.jfields(this)
    invisible(this)
}
BasicFileFilterUtil.jnew_0 <- function() { this <- JR.newObject(BasicFileFilterUtil.jclass); BasicFileFilterUtil.jinit_0(this); this }

BasicFileFilterUtil.jm_getInstance_1 <- function(extension) {
        vector <- BasicArrayListD.jnew_0()
        JR.send(vector, "jm_add_1", extension)
        includeFileExtensionsBooleanFileVisitor <- IncludeFileExtensionsBooleanFileVisitor.jnew_1(vector)
        return(VisitorFileFilter.jnew_1(includeFileExtensionsBooleanFileVisitor))
}



