@echo off
setlocal enabledelayedexpansion

:: Chave da API do ThingSpeak
set API_KEY=WIM49GT8B7M4L6WO

:mainloop
set count=0

:loop
:: Incrementar contador
set /a count+=1

:: Gerar valores randômicos:
:: BPM entre 60 e 180
set /a field1=!random! %% 121 + 60

:: Passos por minuto entre 80 e 200
set /a field2=!random! %% 121 + 80

:: Calorias gastas entre 5 e 30
set /a field3=!random! %% 26 + 5

:: Exibir os valores simulados
echo [Envio !count! de 20]
echo BPM (Field1): !field1!
echo Passos por minuto (Field2): !field2!
echo Calorias gastas (Field3): !field3!

:: Enviar dados para ThingSpeak
curl "https://api.thingspeak.com/update?api_key=%API_KEY%&field1=!field1!&field2=!field2!&field3=!field3!"

:: Esperar 20 segundos antes do próximo envio
timeout /t 20 >nul

:: Repetir até 20 vezes
if !count! lss 20 goto loop

:: Perguntar se o usuário deseja continuar
echo.
set /p exit_choice=Deseja continuar? (Digite 'sair' para encerrar ou pressione Enter para continuar): 
if /i "!exit_choice!"=="sair" goto end
goto mainloop

:end
echo Script encerrado.
pause
