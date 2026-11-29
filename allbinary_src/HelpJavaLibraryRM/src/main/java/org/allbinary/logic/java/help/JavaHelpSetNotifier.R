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
# package org.allbinary.logic.java.help

JavaHelpSetNotifier.jclass <- JR.newClass("JavaHelpSetNotifier", function() JObject.jclass, function() list(),
    list(), FALSE)
JavaHelpSetNotifier.jcell_vector <- NULL
JavaHelpSetNotifier.jclinitDone <- FALSE
JavaHelpSetNotifier.jclinit <- function() {
    if (!JavaHelpSetNotifier.jclinitDone) {
        JavaHelpSetNotifier.jclinitDone <<- TRUE
        JavaHelpSetNotifier.jcell_vector <<- BasicArrayListD.jnew_0()
    }
    invisible(NULL)
}
JavaHelpSetNotifier.jstatic_vector <- function() { JavaHelpSetNotifier.jclinit(); JavaHelpSetNotifier.jcell_vector }
JavaHelpSetNotifier.jsetstatic_vector <- function(jvalue) { JavaHelpSetNotifier.jclinit(); JavaHelpSetNotifier.jcell_vector <<- jvalue; invisible(jvalue) }

JavaHelpSetNotifier.jfields <- function(this) {
    invisible(NULL)
}

JavaHelpSetNotifier.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    JavaHelpSetNotifier.jfields(this)
    invisible(this)
}
JavaHelpSetNotifier.jnew_0 <- function() { this <- JR.newObject(JavaHelpSetNotifier.jclass); JavaHelpSetNotifier.jinit_0(this); this }

JavaHelpSetNotifier.jm_get_0 <- function() {
        return(JavaHelpSetNotifier.jstatic_vector())
}

JavaHelpSetNotifier.jm_isNotified_1 <- function(helpSet) {
        isNotified <- FALSE
        url <- JR.send(helpSet, "jm_getHelpSetURL_0")
        size <- JR.send(JavaHelpSetNotifier.jstatic_vector(), "jm_size_0")
        urlArray <- JR.send(JavaHelpSetNotifier.jstatic_vector(), "jm_toArray_0")
        {
            i <- 0
            while (i < size) {
            nextURL <- JR.aget(urlArray, i)
            if (JR.compareTo(JR.toString(url), JR.toString(nextURL)) == 0) {
                isNotified <- TRUE
            }
                i <- JR.i32(i + 1)
            }
        }
        JR.send(JavaHelpSetNotifier.jstatic_vector(), "jm_add_1", url)
        return(isNotified)
}



