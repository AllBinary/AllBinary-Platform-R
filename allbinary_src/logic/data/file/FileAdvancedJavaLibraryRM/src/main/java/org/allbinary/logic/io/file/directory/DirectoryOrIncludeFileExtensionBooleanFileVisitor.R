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
# package org.allbinary.logic.io.file.directory

DirectoryOrIncludeFileExtensionBooleanFileVisitor.jclass <- JR.newClass("DirectoryOrIncludeFileExtensionBooleanFileVisitor", function() IncludeFileExtensionsBooleanFileVisitor.jclass, function() list(),
    list(includesString = NULL), FALSE)
DirectoryOrIncludeFileExtensionBooleanFileVisitor.jclinitDone <- FALSE
DirectoryOrIncludeFileExtensionBooleanFileVisitor.jclinit <- function() {
    if (!DirectoryOrIncludeFileExtensionBooleanFileVisitor.jclinitDone) {
        DirectoryOrIncludeFileExtensionBooleanFileVisitor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

DirectoryOrIncludeFileExtensionBooleanFileVisitor.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

DirectoryOrIncludeFileExtensionBooleanFileVisitor.jinit_1 <- function(this, filterStringBasicArrayList) {
        IncludeFileExtensionsBooleanFileVisitor.jinit_1(this, filterStringBasicArrayList)
        DirectoryOrIncludeFileExtensionBooleanFileVisitor.jfields(this)
        this$includesString <- NULL
    invisible(this)
}
DirectoryOrIncludeFileExtensionBooleanFileVisitor.jnew_1 <- function(jp1) { this <- JR.newObject(DirectoryOrIncludeFileExtensionBooleanFileVisitor.jclass); DirectoryOrIncludeFileExtensionBooleanFileVisitor.jinit_1(this, jp1); this }

DirectoryOrIncludeFileExtensionBooleanFileVisitor.jinit_2 <- function(this, filterStringBasicArrayList, includesString) {
        IncludeFileExtensionsBooleanFileVisitor.jinit_1(this, filterStringBasicArrayList)
        DirectoryOrIncludeFileExtensionBooleanFileVisitor.jfields(this)
        this$includesString <- includesString
    invisible(this)
}
DirectoryOrIncludeFileExtensionBooleanFileVisitor.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(DirectoryOrIncludeFileExtensionBooleanFileVisitor.jclass); DirectoryOrIncludeFileExtensionBooleanFileVisitor.jinit_2(this, jp1, jp2); this }

DirectoryOrIncludeFileExtensionBooleanFileVisitor.jvm_visit_1 <- function(this, file) {
        if (JR.send(file, "jm_isDirectory_0")) {
            return(TRUE)
        }
        if (is.null(this$includesString) || JR.send(JR.send(file, "jm_getAbsolutePath_0"), "jm_indexOf_1", this$includesString) >= 0) {
            return(JR.sendSuper(DirectoryOrIncludeFileExtensionBooleanFileVisitor.jclass, this, "jm_visit_1", file))
        } else {
            return(FALSE)
        }
}
JR.defineMethod(DirectoryOrIncludeFileExtensionBooleanFileVisitor.jclass, "jm_visit_1", DirectoryOrIncludeFileExtensionBooleanFileVisitor.jvm_visit_1)



