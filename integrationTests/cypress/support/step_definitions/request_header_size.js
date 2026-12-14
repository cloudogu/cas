const {
    When,
    Then
} = require("@badeball/cypress-cucumber-preprocessor");

// Tomcat counts the request line and all headers against maxHttpHeaderSize. Several small headers
// are used instead of one large cookie because nginx rejects any single header above 8 KiB.
When("a request with {int} additional headers of {int} bytes each is sent to the CAS login page", function (headerCount, headerSize) {
    const headers = {};
    for (let i = 1; i <= headerCount; i++) {
        headers["X-Header-Size-Test-" + i] = "x".repeat(headerSize);
    }

    cy.request({
        method: "GET",
        url: Cypress.config().baseUrl + "/cas/login",
        headers: headers,
        failOnStatusCode: false,
    }).as("largeHeaderResponse");
});

Then("the CAS login page is returned instead of a \"Request header is too large\" error", function () {
    cy.get("@largeHeaderResponse").then((response) => {
        // a boolean instead of the body, otherwise a failure prints the whole Tomcat error page
        const isTomcatHeaderError = String(response.body).includes("Request header is too large");
        expect(isTomcatHeaderError, "response is Tomcat's \"Request header is too large\" error page").to.be.false;
        expect(response.status).to.eq(200);
    });
});
