# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.graphics.font

MyFontProcessor.jclass <- JR.newClass("MyFontProcessor", function() JObject.jclass, function() list(),
    list(), FALSE)
MyFontProcessor.jcell_instance <- NULL
MyFontProcessor.jclinitDone <- FALSE
MyFontProcessor.jclinit <- function() {
    if (!MyFontProcessor.jclinitDone) {
        MyFontProcessor.jclinitDone <<- TRUE
        MyFontProcessor.jcell_instance <<- MyFontProcessor.jnew_0()
    }
    invisible(NULL)
}
MyFontProcessor.jstatic_instance <- function() { MyFontProcessor.jclinit(); MyFontProcessor.jcell_instance }
MyFontProcessor.jsetstatic_instance <- function(jvalue) { MyFontProcessor.jclinit(); MyFontProcessor.jcell_instance <<- jvalue; invisible(jvalue) }

MyFontProcessor.jfields <- function(this) {
    invisible(NULL)
}
MyFontProcessor.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    MyFontProcessor.jfields(this)
    invisible(this)
}
MyFontProcessor.jnew_0 <- function() { this <- JR.newObject(MyFontProcessor.jclass); MyFontProcessor.jinit_0(this); this }

MyFontProcessor.jm_defaultCharWidth_1 <- function(font) {
        return(JR.send(font, "jm_charWidth_1", utf8ToInt("C")))
}

MyFontProcessor.jm_defaultStringWidth_2 <- function(font, size) {
        return(JR.imul(MyFontProcessor.jm_defaultCharWidth_1(font), size))
}

MyFontProcessor.jm_getInstance_0 <- function() {
        return(MyFontProcessor.jstatic_instance())
}

MyFontProcessor.jvm_process_1 <- function(this, graphics) {
}
JR.defineMethod(MyFontProcessor.jclass, "jm_process_1", MyFontProcessor.jvm_process_1)



