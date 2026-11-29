# Generated Code Do Not Modify
# package org.apache.xmlrpc

XmlRpcException.jclass <- JR.newClass("XmlRpcException", function() Exception.jclass, function() list(),
    list(), FALSE)
XmlRpcException.jclinitDone <- FALSE
XmlRpcException.jclinit <- function() {
    if (!XmlRpcException.jclinitDone) {
        XmlRpcException.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

XmlRpcException.jfields <- function(this) {
    invisible(NULL)
}

XmlRpcException.jinit_2 <- function(this, code, message) {
        Exception.jinit_1(this, message)
        XmlRpcException.jfields(this)
    invisible(this)
}
XmlRpcException.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(XmlRpcException.jclass); XmlRpcException.jinit_2(this, jp1, jp2); this }



