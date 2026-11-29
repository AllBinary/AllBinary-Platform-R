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

SubDirectory.jclass <- JR.newClass("SubDirectory", function() JObject.jclass, function() list(),
    list(directory = NULL), FALSE)
SubDirectory.jcell_instance <- NULL
SubDirectory.jclinitDone <- FALSE
SubDirectory.jclinit <- function() {
    if (!SubDirectory.jclinitDone) {
        SubDirectory.jclinitDone <<- TRUE
        SubDirectory.jcell_instance <<- SubDirectory.jnew_0()
    }
    invisible(NULL)
}
SubDirectory.jstatic_instance <- function() { SubDirectory.jclinit(); SubDirectory.jcell_instance }
SubDirectory.jsetstatic_instance <- function(jvalue) { SubDirectory.jclinit(); SubDirectory.jcell_instance <<- jvalue; invisible(jvalue) }

SubDirectory.jfields <- function(this) {
    this$directory <- Directory.jm_getInstance_0()
    invisible(NULL)
}

SubDirectory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    SubDirectory.jfields(this)
    invisible(this)
}
SubDirectory.jnew_0 <- function() { this <- JR.newObject(SubDirectory.jclass); SubDirectory.jinit_0(this); this }

SubDirectory.jm_getInstance_0 <- function() {
        return(SubDirectory.jstatic_instance())
}

SubDirectory.jvm_search_2 <- function(this, jp1, jp2) {
}
JR.defineMethod(SubDirectory.jclass, "jm_search_2", SubDirectory.jvm_search_2)

SubDirectory.jvm_search_1 <- function(this, file) {
        return(JR.send(this$directory, "jm_search_2", file, TRUE))
}
JR.defineMethod(SubDirectory.jclass, "jm_search_1", SubDirectory.jvm_search_1)

SubDirectory.jm_toString_1 <- function(files) {
        stringBuffer <- StringMaker.jnew_0()
        NEW_LINE <- JR.get(CommonSeps.jm_getInstance_0(), "NEW_LINE")
        size <- JR.send(files, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            file <- JR.send(files, "jm_get_1", index)
            JR.send(stringBuffer, "jm_append_1", JR.send(file, "jm_getPath_0"))
            JR.send(stringBuffer, "jm_append_1", NEW_LINE)
                index <- JR.i32(index + 1)
            }
        }
        return(JR.toString(stringBuffer))
}



