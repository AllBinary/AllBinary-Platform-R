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
# package org.allbinary.logic.io.file

FileListFetcher.jclass <- JR.newClass("FileListFetcher", function() JObject.jclass, function() list(),
    list(subDirectory = NULL), FALSE)
FileListFetcher.jcell_instance <- NULL
FileListFetcher.jclinitDone <- FALSE
FileListFetcher.jclinit <- function() {
    if (!FileListFetcher.jclinitDone) {
        FileListFetcher.jclinitDone <<- TRUE
        FileListFetcher.jcell_instance <<- FileListFetcher.jnew_0()
    }
    invisible(NULL)
}
FileListFetcher.jstatic_instance <- function() { FileListFetcher.jclinit(); FileListFetcher.jcell_instance }
FileListFetcher.jsetstatic_instance <- function(jvalue) { FileListFetcher.jclinit(); FileListFetcher.jcell_instance <<- jvalue; invisible(jvalue) }

FileListFetcher.jfields <- function(this) {
    this$subDirectory <- SubDirectory.jm_getInstance_0()
    invisible(NULL)
}
FileListFetcher.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    FileListFetcher.jfields(this)
    invisible(this)
}
FileListFetcher.jnew_0 <- function() { this <- JR.newObject(FileListFetcher.jclass); FileListFetcher.jinit_0(this); this }

FileListFetcher.jm_getInstance_0 <- function() {
        return(FileListFetcher.jstatic_instance())
}

FileListFetcher.jvm_getFiles_1 <- function(this, path) {
        jcaught1 <- tryCatch({
            files <- JR.send(this$subDirectory, "jm_search_1", AbFile.jm_createAbFile_1(path))
            return(files)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(e, "jm_printStackTrace_0")
            JR.println(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat("Error: ", JR.str(e))), "\nMsg: ")), JR.str(JR.send(e, "jm_getMessage_0")))))
            } else JR.throw(jcaught1)
        }
        return(NULL)
}
JR.defineMethod(FileListFetcher.jclass, "jm_getFiles_1", FileListFetcher.jvm_getFiles_1)

FileListFetcher.jvm_getFiles_2 <- function(this, jp1, jp2) {
}
JR.defineMethod(FileListFetcher.jclass, "jm_getFiles_2", FileListFetcher.jvm_getFiles_2)

FileListFetcher.jvm_getFiles_3 <- function(this, path, pathIncludes, includeExtension) {
        jcaught1 <- tryCatch({
            includeExtensionBasicArrayList <- BasicArrayListD.jnew_0()
            JR.send(includeExtensionBasicArrayList, "jm_add_1", includeExtension)
            visitorFileFilter <- VisitorFileFilter.jnew_1(DirectoryOrIncludeFileExtensionBooleanFileVisitor.jnew_2(includeExtensionBasicArrayList, pathIncludes))
            files <- JR.send(this$subDirectory, "jm_search_2", visitorFileFilter, AbFile.jm_createAbFile_1(path))
            return(files)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(e, "jm_printStackTrace_0")
            JR.println(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat("Error: ", JR.str(e))), "\nMsg: ")), JR.str(JR.send(e, "jm_getMessage_0")))))
            } else JR.throw(jcaught1)
        }
        return(NULL)
}
JR.defineMethod(FileListFetcher.jclass, "jm_getFiles_3", FileListFetcher.jvm_getFiles_3)

FileListFetcher.jvm_getTrackedFiles_2 <- function(this, jp1, jp2) {
}
JR.defineMethod(FileListFetcher.jclass, "jm_getTrackedFiles_2", FileListFetcher.jvm_getTrackedFiles_2)

FileListFetcher.jvm_getDirectories_1 <- function(this, path) {
        jcaught1 <- tryCatch({
            visitorFileFilter <- VisitorFileFilter.jnew_1(DirectoryBooleanFileVisitor.jnew_0())
            files <- JR.send(this$subDirectory, "jm_search_2", visitorFileFilter, AbFile.jm_createAbFile_1(path))
            return(files)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(e, "jm_printStackTrace_0")
            JR.println(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat("Error: ", JR.str(e))), "\nMsg: ")), JR.str(JR.send(e, "jm_getMessage_0")))))
            } else JR.throw(jcaught1)
        }
        return(NULL)
}
JR.defineMethod(FileListFetcher.jclass, "jm_getDirectories_1", FileListFetcher.jvm_getDirectories_1)



