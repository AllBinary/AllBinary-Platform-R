# Generated Code Do Not Modify
# package org.allbinary.logic.control.crypt

SuperCrypt.jclass <- JR.newClass("SuperCrypt", function() JObject.jclass, function() list(),
    list(), FALSE)
SuperCrypt.jcell_KEYMAX <- 0
SuperCrypt.jclinitDone <- FALSE
SuperCrypt.jclinit <- function() {
    if (!SuperCrypt.jclinitDone) {
        SuperCrypt.jclinitDone <<- TRUE
        SuperCrypt.jcell_KEYMAX <<- 0
    }
    invisible(NULL)
}
SuperCrypt.jstatic_KEYMAX <- function() { SuperCrypt.jclinit(); SuperCrypt.jcell_KEYMAX }
SuperCrypt.jsetstatic_KEYMAX <- function(jvalue) { SuperCrypt.jclinit(); SuperCrypt.jcell_KEYMAX <<- jvalue; invisible(jvalue) }

SuperCrypt.jfields <- function(this) {
    invisible(NULL)
}

SuperCrypt.jinit_1 <- function(this, key) {
    JObject.jinit_0(this)
    SuperCrypt.jfields(this)
    invisible(this)
}
SuperCrypt.jnew_1 <- function(jp1) { this <- JR.newObject(SuperCrypt.jclass); SuperCrypt.jinit_1(this, jp1); this }

SuperCrypt.jvm_encrypt_1 <- function(this, value) {
        return(NULL)
}
JR.defineMethod(SuperCrypt.jclass, "jm_encrypt_1", SuperCrypt.jvm_encrypt_1)

SuperCrypt.jvm_decrypt_1 <- function(this, value) {
        return(NULL)
}
JR.defineMethod(SuperCrypt.jclass, "jm_decrypt_1", SuperCrypt.jvm_decrypt_1)



