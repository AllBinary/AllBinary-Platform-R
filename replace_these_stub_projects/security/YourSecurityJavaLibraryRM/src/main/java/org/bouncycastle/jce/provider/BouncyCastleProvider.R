# Generated Code Do Not Modify
# package org.bouncycastle.jce.provider

BouncyCastleProvider.jclass <- JR.newClass("BouncyCastleProvider", function() Provider.jclass, function() list(),
    list(), FALSE)
BouncyCastleProvider.jcell_info <- NULL
BouncyCastleProvider.jcell_PROVIDER_NAME <- NULL
BouncyCastleProvider.jclinitDone <- FALSE
BouncyCastleProvider.jclinit <- function() {
    if (!BouncyCastleProvider.jclinitDone) {
        BouncyCastleProvider.jclinitDone <<- TRUE
        BouncyCastleProvider.jcell_info <<- "BouncyCastle Security Provider v1.41"
        BouncyCastleProvider.jcell_PROVIDER_NAME <<- "BC"
    }
    invisible(NULL)
}
BouncyCastleProvider.jstatic_info <- function() { BouncyCastleProvider.jclinit(); BouncyCastleProvider.jcell_info }
BouncyCastleProvider.jsetstatic_info <- function(jvalue) { BouncyCastleProvider.jclinit(); BouncyCastleProvider.jcell_info <<- jvalue; invisible(jvalue) }
BouncyCastleProvider.jstatic_PROVIDER_NAME <- function() { BouncyCastleProvider.jclinit(); BouncyCastleProvider.jcell_PROVIDER_NAME }
BouncyCastleProvider.jsetstatic_PROVIDER_NAME <- function(jvalue) { BouncyCastleProvider.jclinit(); BouncyCastleProvider.jcell_PROVIDER_NAME <<- jvalue; invisible(jvalue) }

BouncyCastleProvider.jfields <- function(this) {
    invisible(NULL)
}

BouncyCastleProvider.jinit_0 <- function(this) {
        Provider.jinit_3(this, BouncyCastleProvider.jstatic_PROVIDER_NAME(), 1.41, BouncyCastleProvider.jstatic_info())
        BouncyCastleProvider.jfields(this)
    invisible(this)
}
BouncyCastleProvider.jnew_0 <- function() { this <- JR.newObject(BouncyCastleProvider.jclass); BouncyCastleProvider.jinit_0(this); this }

BouncyCastleProvider.jvm_setParameter_2 <- function(this, parameterName, parameter) {
}
JR.defineMethod(BouncyCastleProvider.jclass, "jm_setParameter_2", BouncyCastleProvider.jvm_setParameter_2)



