Feature: CAS accepts large request headers

  # All dogus share one host, so the browser sends the cookies of every dogu to CAS as well.
  # 8 x 1500 bytes is well above Tomcat's default limit of 8 KiB, but below the 8 KiB per header
  # and 32 KiB in total that nginx accepts.
  Scenario: a request with large headers is answered with the CAS login page
    When a request with 8 additional headers of 1500 bytes each is sent to the CAS login page
    Then the CAS login page is returned instead of a "Request header is too large" error
