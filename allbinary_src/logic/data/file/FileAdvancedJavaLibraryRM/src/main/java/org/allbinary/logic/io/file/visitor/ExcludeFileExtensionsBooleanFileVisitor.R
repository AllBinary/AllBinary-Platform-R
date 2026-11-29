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
# package org.allbinary.logic.io.file.visitor

ExcludeFileExtensionsBooleanFileVisitor.jclass <- JR.newClass("ExcludeFileExtensionsBooleanFileVisitor", function() BooleanFileVisitor.jclass, function() list(),
    list(), FALSE)
ExcludeFileExtensionsBooleanFileVisitor.jclinitDone <- FALSE
ExcludeFileExtensionsBooleanFileVisitor.jclinit <- function() {
    if (!ExcludeFileExtensionsBooleanFileVisitor.jclinitDone) {
        ExcludeFileExtensionsBooleanFileVisitor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ExcludeFileExtensionsBooleanFileVisitor.jfields <- function(this) {
    invisible(NULL)
}

ExcludeFileExtensionsBooleanFileVisitor.jinit_1 <- function(this, filterStringBasicArrayList) {
        BooleanFileVisitor.jinit_1(this, filterStringBasicArrayList)
        ExcludeFileExtensionsBooleanFileVisitor.jfields(this)
    invisible(this)
}
ExcludeFileExtensionsBooleanFileVisitor.jnew_1 <- function(jp1) { this <- JR.newObject(ExcludeFileExtensionsBooleanFileVisitor.jclass); ExcludeFileExtensionsBooleanFileVisitor.jinit_1(this, jp1); this }

ExcludeFileExtensionsBooleanFileVisitor.jvm_visit_1 <- function(this, file) {
        if (JR.send(JR.send(this, "jm_getFilterStringBasicArrayList_0"), "jm_size_0") == 0) {
            return(TRUE)
        }
        return(JR.sendSuper(ExcludeFileExtensionsBooleanFileVisitor.jclass, this, "jm_visit_1", file))
}
JR.defineMethod(ExcludeFileExtensionsBooleanFileVisitor.jclass, "jm_visit_1", ExcludeFileExtensionsBooleanFileVisitor.jvm_visit_1)

ExcludeFileExtensionsBooleanFileVisitor.jvm_visit_2 <- function(this, file, fileNameString) {
        fileNameAndExtension <- JR.send(file, "jm_getPath_0")
        if (JR.length(fileNameAndExtension) > JR.length(fileNameString)) {
            startIndex <- JR.i32(JR.length(fileNameAndExtension) - JR.length(fileNameString))
            fileName <- JR.substring(fileNameAndExtension, startIndex)
            if (JR.compareTo(fileName, fileNameString) == 0) {
                return(FALSE)
            }
        }
        return(TRUE)
}
JR.defineMethod(ExcludeFileExtensionsBooleanFileVisitor.jclass, "jm_visit_2", ExcludeFileExtensionsBooleanFileVisitor.jvm_visit_2)



