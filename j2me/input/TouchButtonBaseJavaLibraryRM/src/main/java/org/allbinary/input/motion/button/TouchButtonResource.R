# 
# To change this license header, choose License Headers in Project Properties. 
# To change this template file, choose Tools | Templates 
# and open the template in the editor.  
# Generated Code Do Not Modify
# package org.allbinary.input.motion.button

TouchButtonResource.jclass <- JR.newClass("TouchButtonResource", function() JObject.jclass, function() list(),
    list(RESOURCE = NULL, HINT = NULL), FALSE)
TouchButtonResource.jclinitDone <- FALSE
TouchButtonResource.jclinit <- function() {
    if (!TouchButtonResource.jclinitDone) {
        TouchButtonResource.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TouchButtonResource.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

TouchButtonResource.jinit_2 <- function(this, resource, hint) {
    JObject.jinit_0(this)
    TouchButtonResource.jfields(this)
        this$RESOURCE <- resource
        this$HINT <- hint
    invisible(this)
}
TouchButtonResource.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(TouchButtonResource.jclass); TouchButtonResource.jinit_2(this, jp1, jp2); this }



