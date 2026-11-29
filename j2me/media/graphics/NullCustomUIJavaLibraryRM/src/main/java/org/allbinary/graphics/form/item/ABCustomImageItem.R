# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item

ABCustomImageItem.jclass <- JR.newClass("ABCustomImageItem", function() ABCustomItem.jclass, function() list(),
    list(yOffset = 0), FALSE)
ABCustomImageItem.jclinitDone <- FALSE
ABCustomImageItem.jclinit <- function() {
    if (!ABCustomImageItem.jclinitDone) {
        ABCustomImageItem.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ABCustomImageItem.jfields <- function(this) {
    this$yOffset <- 0
    invisible(NULL)
}

ABCustomImageItem.jinit_6 <- function(this, label, image, layout, altText, basicColor, yOffset) {
        ABCustomItem.jinit_3(this, label, basicColor, basicColor)
        ABCustomImageItem.jfields(this)
    invisible(this)
}
ABCustomImageItem.jnew_6 <- function(jp1, jp2, jp3, jp4, jp5, jp6) { this <- JR.newObject(ABCustomImageItem.jclass); ABCustomImageItem.jinit_6(this, jp1, jp2, jp3, jp4, jp5, jp6); this }

ABCustomImageItem.jvm_getImage_0 <- function(this) {
        return(NullImage.jstatic_NULL_IMAGE())
}
JR.defineMethod(ABCustomImageItem.jclass, "jm_getImage_0", ABCustomImageItem.jvm_getImage_0)



