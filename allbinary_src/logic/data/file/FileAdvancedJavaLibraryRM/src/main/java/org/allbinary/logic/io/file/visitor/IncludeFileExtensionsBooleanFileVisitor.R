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

IncludeFileExtensionsBooleanFileVisitor.jclass <- JR.newClass("IncludeFileExtensionsBooleanFileVisitor", function() BooleanFileVisitor.jclass, function() list(),
    list(), FALSE)
IncludeFileExtensionsBooleanFileVisitor.jclinitDone <- FALSE
IncludeFileExtensionsBooleanFileVisitor.jclinit <- function() {
    if (!IncludeFileExtensionsBooleanFileVisitor.jclinitDone) {
        IncludeFileExtensionsBooleanFileVisitor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

IncludeFileExtensionsBooleanFileVisitor.jfields <- function(this) {
    invisible(NULL)
}

IncludeFileExtensionsBooleanFileVisitor.jinit_1 <- function(this, filterStringBasicArrayList) {
        BooleanFileVisitor.jinit_1(this, filterStringBasicArrayList)
        IncludeFileExtensionsBooleanFileVisitor.jfields(this)
    invisible(this)
}
IncludeFileExtensionsBooleanFileVisitor.jnew_1 <- function(jp1) { this <- JR.newObject(IncludeFileExtensionsBooleanFileVisitor.jclass); IncludeFileExtensionsBooleanFileVisitor.jinit_1(this, jp1); this }

IncludeFileExtensionsBooleanFileVisitor.jvm_visit_1 <- function(this, file) {
        if (JR.send(JR.send(this, "jm_getFilterStringBasicArrayList_0"), "jm_size_0") == 0) {
            return(FALSE)
        }
        return(JR.sendSuper(IncludeFileExtensionsBooleanFileVisitor.jclass, this, "jm_visit_1", file))
}
JR.defineMethod(IncludeFileExtensionsBooleanFileVisitor.jclass, "jm_visit_1", IncludeFileExtensionsBooleanFileVisitor.jvm_visit_1)

IncludeFileExtensionsBooleanFileVisitor.jvm_visit_2 <- function(this, file, fileNameString) {
        fileNameAndExtension <- JR.send(file, "jm_getPath_0")
        if (JR.length(fileNameAndExtension) > JR.length(fileNameString)) {
            startIndex <- JR.i32(JR.length(fileNameAndExtension) - JR.length(fileNameString))
            fileName <- JR.substring(fileNameAndExtension, startIndex)
            if (JR.compareTo(fileName, fileNameString) == 0) {
                return(TRUE)
            }
        }
        return(FALSE)
}
JR.defineMethod(IncludeFileExtensionsBooleanFileVisitor.jclass, "jm_visit_2", IncludeFileExtensionsBooleanFileVisitor.jvm_visit_2)



