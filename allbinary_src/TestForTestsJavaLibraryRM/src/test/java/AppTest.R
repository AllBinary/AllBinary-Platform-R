# Generated Code Do Not Modify

AppTest.jclass <- JR.newClass("AppTest", function() JObject.jclass, function() list(),
    list(), FALSE)
AppTest.jclinitDone <- FALSE
AppTest.jclinit <- function() {
    if (!AppTest.jclinitDone) {
        AppTest.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AppTest.jfields <- function(this) {
    invisible(NULL)
}
AppTest.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AppTest.jfields(this)
    invisible(this)
}
AppTest.jnew_0 <- function() { this <- JR.newObject(AppTest.jclass); AppTest.jinit_0(this); this }

AppTest.jvm_testAddition_0 <- function(this) {
        Assertions.jm_assertEquals_2(2, JR.i32(1 + 1))
}
JR.defineMethod(AppTest.jclass, "jm_testAddition_0", AppTest.jvm_testAddition_0)

AppTest.jvm_testStringEquality_0 <- function(this) {
        expected <- "Hello World!"
        actual <- "Hello World!"
        Assertions.jm_assertEquals_2(expected, actual)
}
JR.defineMethod(AppTest.jclass, "jm_testStringEquality_0", AppTest.jvm_testStringEquality_0)

AppTest.jvm_testBooleanAssertions_0 <- function(this) {
        Assertions.jm_assertTrue_1(TRUE)
        Assertions.jm_assertFalse_1(FALSE)
}
JR.defineMethod(AppTest.jclass, "jm_testBooleanAssertions_0", AppTest.jvm_testBooleanAssertions_0)



