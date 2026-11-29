# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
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
# package org.allbinary.java.runtime.process.git

#Do not use this instead just skip target, build, Application paths.
GitProcessHelper.jclass <- JR.newClass("GitProcessHelper", function() JObject.jclass, function() list(),
    list(trackedStrings = NULL), FALSE)
GitProcessHelper.jcell_instance <- NULL
GitProcessHelper.jclinitDone <- FALSE
GitProcessHelper.jclinit <- function() {
    if (!GitProcessHelper.jclinitDone) {
        GitProcessHelper.jclinitDone <<- TRUE
        GitProcessHelper.jcell_instance <<- GitProcessHelper.jnew_0()
    }
    invisible(NULL)
}
GitProcessHelper.jstatic_instance <- function() { GitProcessHelper.jclinit(); GitProcessHelper.jcell_instance }
GitProcessHelper.jsetstatic_instance <- function(jvalue) { GitProcessHelper.jclinit(); GitProcessHelper.jcell_instance <<- jvalue; invisible(jvalue) }

GitProcessHelper.jfields <- function(this) {
    this$trackedStrings <- TrackedStrings.jm_getInstance_0()
    invisible(NULL)
}

GitProcessHelper.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GitProcessHelper.jfields(this)
        logUtil <- LogUtil.jm_getInstance_0()
        commonStrings <- CommonStrings.jm_getInstance_0()
        THIS_IS_SLOW <- "This is slow consider path exclusion instead"
        JR.send(logUtil, "jm_putF_3", THIS_IS_SLOW, this, JR.get(commonStrings, "CONSTRUCTOR"))
    invisible(this)
}
GitProcessHelper.jnew_0 <- function() { this <- JR.newObject(GitProcessHelper.jclass); GitProcessHelper.jinit_0(this); this }

GitProcessHelper.jm_getInstance_0 <- function() {
        return(GitProcessHelper.jstatic_instance())
}

GitProcessHelper.jvm_trackedFiles_2 <- function(this, rootAsString, pathspec) {
        return(JR.send(this, "jm_trackedFiles_3", rootAsString, pathspec, ".java"))
}
JR.defineMethod(GitProcessHelper.jclass, "jm_trackedFiles_2", GitProcessHelper.jvm_trackedFiles_2)

GitProcessHelper.jvm_trackedFiles_3 <- function(this, rootAsString, pathspec, suffix) {
        process <- JR.send(JR.send(ProcessBuilder.jnew_7(JR.get(this$trackedStrings, "GIT_COMMAND"), JR.get(this$trackedStrings, "CHANGE_DIRECTORY_OPTION"), rootAsString, JR.get(this$trackedStrings, "LIST_FILES_COMMAND"), JR.get(this$trackedStrings, "SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE"), JR.get(this$trackedStrings, "PATHSPEC_SEPARATOR"), pathspec), "jm_redirectError_1", JR.get(ProcessBuilder.jstatic_Redirect(), "INHERIT")), "jm_start_0")
        output <- JR.send(JR.send(process, "jm_getInputStream_0"), "jm_readAllBytes_0")
        exitCode <- JR.send(process, "jm_waitFor_0")
        if (exitCode != 0) {
            JR.throw(IllegalStateException.jnew_1(JR.toString(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "git ls-files failed for "), "jm_append_1", rootAsString), "jm_append_1", " with exit code "), "jm_appendint_1", exitCode))))
        }
        files <- ArrayList.jnew_0()
        start <- 0
        relativePath <- NULL
        {
            index <- 0
            while (index < JR.alength(output)) {
            if (JR.aget(output, index) == 0) {
                relativePath <- JR.newString(output, start, JR.i32(index - start), StandardCharsets.jstatic_UTF_8())
                if (JR.endsWith(relativePath, suffix)) {
                    JR.send(files, "jm_add_1", relativePath)
                }
                start <- JR.i32(index + 1)
            }
                index <- JR.i32(index + 1)
            }
        }
        return(files)
}
JR.defineMethod(GitProcessHelper.jclass, "jm_trackedFiles_3", GitProcessHelper.jvm_trackedFiles_3)

GitProcessHelper.jvm_isTracked_1 <- function(this, file) {
        jcaught1 <- tryCatch({
            nativeFile <- AbFileNativeUtil.jm_get_1(file)
            parentFile <- JR.send(nativeFile, "jm_getParentFile_0")
            process <- JR.send(JR.send(ProcessBuilder.jnew_7(JR.get(this$trackedStrings, "GIT_COMMAND"), JR.get(this$trackedStrings, "CHANGE_DIRECTORY_OPTION"), JR.send(parentFile, "jm_getPath_0"), JR.get(this$trackedStrings, "LIST_FILES_COMMAND"), JR.get(this$trackedStrings, "ERROR_UNMATCH_OPTION"), JR.get(this$trackedStrings, "PATHSPEC_SEPARATOR"), JR.send(nativeFile, "jm_getName_0")), "jm_redirectErrorStream_1", TRUE), "jm_start_0")
            JR.send(JR.send(process, "jm_getInputStream_0"), "jm_readAllBytes_0")
            return(JR.same(JR.send(process, "jm_waitFor_0"), 0))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(GitProcessHelper.jclass, "jm_isTracked_1", GitProcessHelper.jvm_isTracked_1)



