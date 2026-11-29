# 
# To change this license header, choose License Headers in Project Properties. 
# To change this template file, choose Tools | Templates 
# and open the template in the editor.  
# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script

JTreeInterfaceFactory.jclass <- JR.newClass("JTreeInterfaceFactory", function() JObject.jclass, function() list(),
    list(jTreeInterface = NULL), FALSE)
JTreeInterfaceFactory.jcell_instance <- NULL
JTreeInterfaceFactory.jclinitDone <- FALSE
JTreeInterfaceFactory.jclinit <- function() {
    if (!JTreeInterfaceFactory.jclinitDone) {
        JTreeInterfaceFactory.jclinitDone <<- TRUE
        JTreeInterfaceFactory.jcell_instance <<- JTreeInterfaceFactory.jnew_0()
    }
    invisible(NULL)
}
JTreeInterfaceFactory.jstatic_instance <- function() { JTreeInterfaceFactory.jclinit(); JTreeInterfaceFactory.jcell_instance }
JTreeInterfaceFactory.jsetstatic_instance <- function(jvalue) { JTreeInterfaceFactory.jclinit(); JTreeInterfaceFactory.jcell_instance <<- jvalue; invisible(jvalue) }

JTreeInterfaceFactory.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}
JTreeInterfaceFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    JTreeInterfaceFactory.jfields(this)
    invisible(this)
}
JTreeInterfaceFactory.jnew_0 <- function() { this <- JR.newObject(JTreeInterfaceFactory.jclass); JTreeInterfaceFactory.jinit_0(this); this }

JTreeInterfaceFactory.jm_getInstance_0 <- function() {
        return(JTreeInterfaceFactory.jstatic_instance())
}

JTreeInterfaceFactory.jvm_set_1 <- function(this, jTreeInterface) {
        this$jTreeInterface <- jTreeInterface
}
JR.defineMethod(JTreeInterfaceFactory.jclass, "jm_set_1", JTreeInterfaceFactory.jvm_set_1)

JTreeInterfaceFactory.jvm_getJTreeInterface_0 <- function(this) {
        return(this$jTreeInterface)
}
JR.defineMethod(JTreeInterfaceFactory.jclass, "jm_getJTreeInterface_0", JTreeInterfaceFactory.jvm_getJTreeInterface_0)



