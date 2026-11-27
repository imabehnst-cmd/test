@echo off
echo %temp% klasorunu temizliyorum...
rd /s /q "%temp%"
md "%temp%"
echo %temp% klasoru temizlendi.

echo Prefetch klasorunu temizliyorum...
del /s /f /q C:\Windows\Prefetch\*.* >nul 2>&1
echo Prefetch klasoru temizlendi.

echo IP konfigurasyonunu resetliyorum...
ipconfig /release
ipconfig /renew
ipconfig /flushdns
echo IP konfigurasyonu resetlendi.

echo Winsock sıfırlanıyor...
netsh winsock reset
netsh int ip reset
echo Winsock sıfırlandı.

echo Sistem temizligi yapiyorum...
cleanmgr /sagerun:1
echo Sistem temizligi tamamlandi.

echo Islemler basariyla tamamlandi.
pause
