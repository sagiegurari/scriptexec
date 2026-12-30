context("Demos")

describe("Demos", {
    it("all demos", {
        directory <- system.file("demo", package = "scriptexec")
        files <- list.files(path = directory, pattern = "\\.R$")
        expect_gt(length(files), 0)
        for (file in files) {
            r_file <- file.path(directory, file)
            expect_no_error(sys.source(r_file, envir = new.env()))
        }
    })
})
