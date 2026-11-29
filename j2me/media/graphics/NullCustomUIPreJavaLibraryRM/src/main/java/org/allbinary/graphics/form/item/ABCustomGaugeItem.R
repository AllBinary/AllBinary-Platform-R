# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item

ABCustomGaugeItem.jclass <- JR.newClass("ABCustomGaugeItem", function() ABCustomItem.jclass, function() list(),
    list(), FALSE)
ABCustomGaugeItem.jcell_NULL_GAUGE_ITEM <- NULL
ABCustomGaugeItem.jclinitDone <- FALSE
ABCustomGaugeItem.jclinit <- function() {
    if (!ABCustomGaugeItem.jclinitDone) {
        ABCustomGaugeItem.jclinitDone <<- TRUE
        ABCustomGaugeItem.jcell_NULL_GAUGE_ITEM <<- ABCustomGaugeItem.jnew_5(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), 1, 0, JR.get(BasicColorFactory.jm_getInstance_0(), "BLACK"), JR.get(BasicColorFactory.jm_getInstance_0(), "WHITE"))
    }
    invisible(NULL)
}
ABCustomGaugeItem.jstatic_NULL_GAUGE_ITEM <- function() { ABCustomGaugeItem.jclinit(); ABCustomGaugeItem.jcell_NULL_GAUGE_ITEM }
ABCustomGaugeItem.jsetstatic_NULL_GAUGE_ITEM <- function(jvalue) { ABCustomGaugeItem.jclinit(); ABCustomGaugeItem.jcell_NULL_GAUGE_ITEM <<- jvalue; invisible(jvalue) }

ABCustomGaugeItem.jfields <- function(this) {
    invisible(NULL)
}

ABCustomGaugeItem.jinit_5 <- function(this, label, maxValue, initialValue, backgroundBasicColor, foregroundBasicColor) {
        ABCustomItem.jinit_3(this, label, backgroundBasicColor, foregroundBasicColor)
        ABCustomGaugeItem.jfields(this)
    invisible(this)
}
ABCustomGaugeItem.jnew_5 <- function(jp1, jp2, jp3, jp4, jp5) { this <- JR.newObject(ABCustomGaugeItem.jclass); ABCustomGaugeItem.jinit_5(this, jp1, jp2, jp3, jp4, jp5); this }



