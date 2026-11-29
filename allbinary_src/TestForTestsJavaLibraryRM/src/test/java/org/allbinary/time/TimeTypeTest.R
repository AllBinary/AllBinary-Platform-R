# Generated Code Do Not Modify
# package org.allbinary.time

TimeTypeTest.jclass <- JR.newClass("TimeTypeTest", function() JObject.jclass, function() list(),
    list(), FALSE)
TimeTypeTest.jclinitDone <- FALSE
TimeTypeTest.jclinit <- function() {
    if (!TimeTypeTest.jclinitDone) {
        TimeTypeTest.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TimeTypeTest.jfields <- function(this) {
    invisible(NULL)
}
TimeTypeTest.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TimeTypeTest.jfields(this)
    invisible(this)
}
TimeTypeTest.jnew_0 <- function() { this <- JR.newObject(TimeTypeTest.jclass); TimeTypeTest.jinit_0(this); this }

TimeTypeTest.jm_millisForHourLocal_1 <- function(hour) {
        cal <- Calendar.jm_getInstance_0()
        JR.send(cal, "jm_set_2", Calendar.jstatic_HOUR_OF_DAY(), hour)
        JR.send(cal, "jm_set_2", Calendar.jstatic_MINUTE(), 0)
        JR.send(cal, "jm_set_2", Calendar.jstatic_SECOND(), 0)
        JR.send(cal, "jm_set_2", Calendar.jstatic_MILLISECOND(), 0)
        return(JR.send(cal, "jm_getTimeInMillis_0"))
}

TimeTypeTest.jvm_isNight_returnsTrue_for_hours_less_than_6_0 <- function(this) {
        invisible("Otherwise - statement - ForEachStmt")
}
JR.defineMethod(TimeTypeTest.jclass, "jm_isNight_returnsTrue_for_hours_less_than_6_0", TimeTypeTest.jvm_isNight_returnsTrue_for_hours_less_than_6_0)

TimeTypeTest.jvm_isNight_returnsTrue_for_hours_greater_than_18_0 <- function(this) {
        invisible("Otherwise - statement - ForEachStmt")
}
JR.defineMethod(TimeTypeTest.jclass, "jm_isNight_returnsTrue_for_hours_greater_than_18_0", TimeTypeTest.jvm_isNight_returnsTrue_for_hours_greater_than_18_0)

TimeTypeTest.jvm_isNight_returnsFalse_for_boundary_hours_6_and_18_0 <- function(this) {
        invisible("Otherwise - statement - ForEachStmt")
}
JR.defineMethod(TimeTypeTest.jclass, "jm_isNight_returnsFalse_for_boundary_hours_6_and_18_0", TimeTypeTest.jvm_isNight_returnsFalse_for_boundary_hours_6_and_18_0)

TimeTypeTest.jvm_getNightOrDay_returns_expected_label_0 <- function(this) {
        nightUtil <- TimeTypeTest_TestableTimeTypeUtil.jnew_1(0)
        Assertions.jm_assertEquals_2(JR.get(nightUtil, "NIGHT"), JR.send(nightUtil, "jm_getNightOrDay_0"))
        dayUtil <- TimeTypeTest_TestableTimeTypeUtil.jnew_1(12)
        Assertions.jm_assertEquals_2(JR.get(dayUtil, "DAY"), JR.send(dayUtil, "jm_getNightOrDay_0"))
}
JR.defineMethod(TimeTypeTest.jclass, "jm_getNightOrDay_returns_expected_label_0", TimeTypeTest.jvm_getNightOrDay_returns_expected_label_0)

TimeTypeTest.jvm_getHourOfDay_long_converts_epoch_to_local_hour_0 <- function(this) {
        util <- TimeTypeUtil.jnew_0()
        invisible("Otherwise - statement - ForEachStmt")
}
JR.defineMethod(TimeTypeTest.jclass, "jm_getHourOfDay_long_converts_epoch_to_local_hour_0", TimeTypeTest.jvm_getHourOfDay_long_converts_epoch_to_local_hour_0)

TimeTypeTest.jvm_isNight_long_expected_ranges_0 <- function(this) {
        util <- TimeTypeUtil.jnew_0()
        invisible("Otherwise - statement - ForEachStmt")
        invisible("Otherwise - statement - ForEachStmt")
}
JR.defineMethod(TimeTypeTest.jclass, "jm_isNight_long_expected_ranges_0", TimeTypeTest.jvm_isNight_long_expected_ranges_0)

TimeTypeTest.jvm_getNightOrDay_long_consistency_0 <- function(this) {
        util <- TimeTypeUtil.jnew_0()
        nightMillis <- TimeTypeTest.jm_millisForHourLocal_1(0)
        dayMillis <- TimeTypeTest.jm_millisForHourLocal_1(12)
        Assertions.jm_assertEquals_2(JR.get(util, "NIGHT"), JR.send(util, "jm_getNightOrDay_1", nightMillis))
        Assertions.jm_assertEquals_2(JR.get(util, "DAY"), JR.send(util, "jm_getNightOrDay_1", dayMillis))
}
JR.defineMethod(TimeTypeTest.jclass, "jm_getNightOrDay_long_consistency_0", TimeTypeTest.jvm_getNightOrDay_long_consistency_0)

TimeTypeTest.jvm_boundaries_day_for_long_based_api_0 <- function(this) {
        util <- TimeTypeUtil.jnew_0()
        invisible("Otherwise - statement - ForEachStmt")
}
JR.defineMethod(TimeTypeTest.jclass, "jm_boundaries_day_for_long_based_api_0", TimeTypeTest.jvm_boundaries_day_for_long_based_api_0)

TimeTypeTest.jvm_constants_accessible_and_stable_0 <- function(this) {
        util <- TimeTypeUtil.jnew_0()
        Assertions.jm_assertEquals_2("Night", JR.get(util, "NIGHT"))
        Assertions.jm_assertEquals_2("Day", JR.get(util, "DAY"))
}
JR.defineMethod(TimeTypeTest.jclass, "jm_constants_accessible_and_stable_0", TimeTypeTest.jvm_constants_accessible_and_stable_0)

TimeTypeTest.jvm_getInstance_returns_same_singleton_0 <- function(this) {
        a <- TimeTypeUtil.jm_getInstance_0()
        b <- TimeTypeUtil.jm_getInstance_0()
        Assertions.jm_assertSame_2(a, b)
}
JR.defineMethod(TimeTypeTest.jclass, "jm_getInstance_returns_same_singleton_0", TimeTypeTest.jvm_getInstance_returns_same_singleton_0)

TimeTypeTest_TestableTimeTypeUtil.jclass <- JR.newClass("TimeTypeTest_TestableTimeTypeUtil", function() TimeTypeUtil.jclass, function() list(),
    list(hour = 0), FALSE)
TimeTypeTest_TestableTimeTypeUtil.jclinitDone <- FALSE
TimeTypeTest_TestableTimeTypeUtil.jclinit <- function() {
    if (!TimeTypeTest_TestableTimeTypeUtil.jclinitDone) {
        TimeTypeTest_TestableTimeTypeUtil.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TimeTypeTest_TestableTimeTypeUtil.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

TimeTypeTest_TestableTimeTypeUtil.jinit_1 <- function(this, hour) {
        TimeTypeUtil.jinit_0(this)
        TimeTypeTest_TestableTimeTypeUtil.jfields(this)
            this$hour <- hour
        invisible(this)
}
TimeTypeTest_TestableTimeTypeUtil.jnew_1 <- function(jp1) { this <- JR.newObject(TimeTypeTest_TestableTimeTypeUtil.jclass); TimeTypeTest_TestableTimeTypeUtil.jinit_1(this, jp1); this }

TimeTypeTest_TestableTimeTypeUtil.jvm_getHourOfDay_0 <- function(this) {
            return(this$hour)
}
JR.defineMethod(TimeTypeTest_TestableTimeTypeUtil.jclass, "jm_getHourOfDay_0", TimeTypeTest_TestableTimeTypeUtil.jvm_getHourOfDay_0)




