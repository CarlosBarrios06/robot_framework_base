*** Settings ***
Resource        ../lafise-login/login.test.robot
Library         DataDriver    file=../lafise-login/datos.csv    encoding=utf_8
Test Template   Abrir Login

*** Test Cases ***
Login Con PIN
    No Operation

