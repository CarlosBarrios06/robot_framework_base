*** Settings ***
Library    AppiumLibrary
# Library         DataDriver    file=datos.csv    encoding=utf_8

*** Variables ***
${REMOTE_URL}             http://127.0.0.1:4723
${DEVICE_NAME}            SM_A556E
${PLATFORM_NAME}          Android
${PLATFORM_VERSION}       14
${Android_Automation_Name}  UIAutomator2


# *** Test Cases ***
# [Documentation]    Este test será ejecutado por DataDriver usando el Test Template
*** Keywords ***
Abrir Login
    [Arguments]    ${PIN}

    # Abrir la app
    Open Application
    ...    ${REMOTE_URL}
    ...    platformName=${PLATFORM_NAME}
    ...    deviceName=${DEVICE_NAME}
    ...    automationName=${Android_Automation_Name}
    ...    platformVersion=${PLATFORM_VERSION}
    ...    appPackage=${APP_PACKAGE}
    ...    appActivity=${APP_ACTIVITY}
    ...    noReset=true
    ...    fullReset=false
    ...    newCommandTimeout=20000

    Sleep    5s
    Log To Console    LAFISE abierto con éxito

    # Click en el botón return cuando pide huella y presionar en iniciar sesion en caso de que no lo pida
    ${sinHuella}=    Run Keyword And Return Status    Page Should Contain Text    Se ha cerrado la sesión     #Verifica que no pida huella
    IF    ${sinHuella}
        
        Click Text       text=Se ha cerrado la sesión 
        Sleep    3s
    ELSE
        Log To Console    "Se pidió huella, presiono Return"        #Pide huella
        Press Keycode    4
    END
    
    
    # Permite al bot interpretar correctamente la lista
    ${pin_list}=    Evaluate    ${PIN}
    
    # Iterar sobre cada dígito del PIN y hacer click
    FOR    ${digit}    IN    @{pin_list}
        Click Text       text=${digit} 
        Sleep    1s
    END

    Close Application
    #  Sleep    3s
    # Log To Console    Telegram abierto con éxito
    # Click Element    xpath=//android.view.ViewGroup[@content-desc="6"]