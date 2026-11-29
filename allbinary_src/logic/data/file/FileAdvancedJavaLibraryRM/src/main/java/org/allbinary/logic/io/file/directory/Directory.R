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

Directory.jclass <- JR.newClass("Directory", function() JObject.jclass, function() list(),
    list(), FALSE)
Directory.jcell_instance <- NULL
Directory.jclinitDone <- FALSE
Directory.jclinit <- function() {
    if (!Directory.jclinitDone) {
        Directory.jclinitDone <<- TRUE
        Directory.jcell_instance <<- Directory.jnew_0()
    }
    invisible(NULL)
}
Directory.jstatic_instance <- function() { Directory.jclinit(); Directory.jcell_instance }
Directory.jsetstatic_instance <- function(jvalue) { Directory.jclinit(); Directory.jcell_instance <<- jvalue; invisible(jvalue) }

Directory.jfields <- function(this) {
    invisible(NULL)
}

Directory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    Directory.jfields(this)
    invisible(this)
}
Directory.jnew_0 <- function() { this <- JR.newObject(Directory.jclass); Directory.jinit_0(this); this }

Directory.jm_getInstance_0 <- function() {
        return(Directory.jstatic_instance())
}

Directory.jvm_create_1 <- function(this, jp1) {
}
JR.defineMethod(Directory.jclass, "jm_create_1", Directory.jvm_create_1)

Directory.jvm_remove_1 <- function(this, jp1) {
}
JR.defineMethod(Directory.jclass, "jm_remove_1", Directory.jvm_remove_1)

Directory.jvm_search_2 <- function(this, jp1, jp2) {
}
JR.defineMethod(Directory.jclass, "jm_search_2", Directory.jvm_search_2)

Directory.jvm_search_3 <- function(this, jp1, jp2, jp3) {
}
JR.defineMethod(Directory.jclass, "jm_search_3", Directory.jvm_search_3)

Directory.jvm_search_1 <- function(this, file) {
        return(JR.send(this, "jm_search_2", file, FALSE))
}
JR.defineMethod(Directory.jclass, "jm_search_1", Directory.jvm_search_1)



