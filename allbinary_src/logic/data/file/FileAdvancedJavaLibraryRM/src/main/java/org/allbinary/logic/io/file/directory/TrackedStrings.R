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
# package org.allbinary.logic.io.file.directory

TrackedStrings.jclass <- JR.newClass("TrackedStrings", function() JObject.jclass, function() list(),
    list(TARGET_PATH_WINDOWS = NULL, TARGET_PATH_UNIX = NULL, HTML_TEMP = NULL, APPLICATION = NULL, APP = NULL, GIT_COMMAND = NULL, CHANGE_DIRECTORY_OPTION = NULL, LIST_FILES_COMMAND = NULL, ERROR_UNMATCH_OPTION = NULL, PATHSPEC_SEPARATOR = NULL, SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE = NULL), FALSE)
TrackedStrings.jcell_instance <- NULL
TrackedStrings.jclinitDone <- FALSE
TrackedStrings.jclinit <- function() {
    if (!TrackedStrings.jclinitDone) {
        TrackedStrings.jclinitDone <<- TRUE
        TrackedStrings.jcell_instance <<- TrackedStrings.jnew_0()
    }
    invisible(NULL)
}
TrackedStrings.jstatic_instance <- function() { TrackedStrings.jclinit(); TrackedStrings.jcell_instance }
TrackedStrings.jsetstatic_instance <- function(jvalue) { TrackedStrings.jclinit(); TrackedStrings.jcell_instance <<- jvalue; invisible(jvalue) }

TrackedStrings.jfields <- function(this) {
    this$TARGET_PATH_WINDOWS <- "\\target\\"
    this$TARGET_PATH_UNIX <- "/target/"
    this$HTML_TEMP <- "HTMLTemp"
    this$APPLICATION <- "Application"
    this$APP <- "\\app"
    this$GIT_COMMAND <- "git"
    this$CHANGE_DIRECTORY_OPTION <- "-C"
    this$LIST_FILES_COMMAND <- "ls-files"
    this$ERROR_UNMATCH_OPTION <- "--error-unmatch"
    this$PATHSPEC_SEPARATOR <- "--"
    this$SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE <- "-z"
    invisible(NULL)
}
TrackedStrings.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TrackedStrings.jfields(this)
    invisible(this)
}
TrackedStrings.jnew_0 <- function() { this <- JR.newObject(TrackedStrings.jclass); TrackedStrings.jinit_0(this); this }

TrackedStrings.jm_getInstance_0 <- function() {
        return(TrackedStrings.jstatic_instance())
}



