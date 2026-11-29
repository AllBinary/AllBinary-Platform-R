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

DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.jclass <- JR.newClass("DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor", function() IncludeFileExtensionsBooleanFileVisitor.jclass, function() list(),
    list(trackedStrings = NULL, gitProcessHelper = NULL, includesString = NULL), FALSE)
DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.jclinitDone <- FALSE
DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.jclinit <- function() {
    if (!DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.jclinitDone) {
        DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.jfields <- function(this) {
    this$trackedStrings <- TrackedStrings.jm_getInstance_0()
    this$gitProcessHelper <- GitProcessHelper.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.jinit_1 <- function(this, filterStringBasicArrayList) {
        IncludeFileExtensionsBooleanFileVisitor.jinit_1(this, filterStringBasicArrayList)
        DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.jfields(this)
        this$includesString <- NULL
    invisible(this)
}
DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.jnew_1 <- function(jp1) { this <- JR.newObject(DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.jclass); DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.jinit_1(this, jp1); this }

DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.jinit_2 <- function(this, filterStringBasicArrayList, includesString) {
        IncludeFileExtensionsBooleanFileVisitor.jinit_1(this, filterStringBasicArrayList)
        DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.jfields(this)
        this$includesString <- includesString
    invisible(this)
}
DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.jclass); DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.jinit_2(this, jp1, jp2); this }

DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.jvm_visit_1 <- function(this, file) {
        if (JR.send(file, "jm_isDirectory_0")) {
            return(TRUE)
        }
        if (is.null(this$includesString) || JR.send(JR.send(file, "jm_getAbsolutePath_0"), "jm_indexOf_1", this$includesString) >= 0) {
            return(JR.sendSuper(DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.jclass, this, "jm_visit_1", file))
        } else {
            return(FALSE)
        }
}
JR.defineMethod(DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.jclass, "jm_visit_1", DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.jvm_visit_1)

DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.jvm_visit_2 <- function(this, file, fileNameString) {
        filePath <- JR.send(file, "jm_getPath_0")
        if (JR.sendSuper(DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.jclass, this, "jm_visit_2", file, fileNameString)) {
            if (!(JR.contains(filePath, JR.get(this$trackedStrings, "APPLICATION")) || JR.contains(filePath, JR.get(this$trackedStrings, "APP")) || JR.contains(filePath, JR.get(this$trackedStrings, "HTML_TEMP")))) {
                if (!(JR.contains(filePath, JR.get(this$trackedStrings, "TARGET_PATH_WINDOWS")) || JR.contains(filePath, JR.get(this$trackedStrings, "TARGET_PATH_UNIX")))) {
                    if (JR.send(this$gitProcessHelper, "jm_isTracked_1", file)) {
                        return(TRUE)
                    } else {
                        invisible(NULL)
                    }
                } else {
                    invisible(NULL)
                }
            } else {
                invisible(NULL)
            }
        }
        return(FALSE)
}
JR.defineMethod(DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.jclass, "jm_visit_2", DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.jvm_visit_2)

DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.jm_main_1 <- function(args) {
        commonFileStrings <- CommonDataFileStrings.jm_getInstance_0()
        list <- BasicArrayListD.jnew_0()
        JR.send(list, "jm_add_1", JR.get(commonFileStrings, "JAVA"))
        filePath <- "G:\\mnt\\bc\\mydev\\games\\ZeptoRacer\\platform\\j2se\\ZeptoRacerStaticPathsJ2SEM\\target\\dependency\\org\\allbinary\\logic\\system\\security\\licensing\\ZeptoRacerPCClientInformation.java"
        result <- JR.send(DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.jnew_1(list), "jm_visit_1", AbFile.jm_createAbFileFromRawPath_1(filePath))
        JR.println(JR.str(JR.concat(JR.str(JR.concat(JR.str(filePath), " is Tracked: ")), JR.boolean(result))))
}



