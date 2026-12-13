#$src = hello-msgbox
all: fizzbuzz.exe loopexample.exe loopexample1.exe

hello-msgbox.exe: hello-msgbox.obj
	link hello-msgbox /subsystem:console /defaultlib:kernel32.lib /defaultlib:user32.lib /entry:main /LIBPATH:"C:\Program Files (x86)\Windows Kits\10\Lib\10.0.19041.0\um\x64" 

hello-msgbox.obj: hello-msgbox.asm
	ml64 /c hello-msgbox.asm 
	
hello.exe: hello.obj
	link hello.obj /subsystem:console /defaultlib:kernel32.lib /defaultlib:user32.lib 

hello.obj: hello.cpp
	cl -c hello.cpp

fizzbuzz.exe: fizzbuzz.obj
	link /DEBUG /PDB:fizzbuzz.pdb fizzbuzz.obj /subsystem:console /defaultlib:kernel32.lib /defaultlib:user32.lib /defaultlib:msvcrt.lib /entry:main /LIBPATH:"C:\Program Files (x86)\Windows Kits\10\Lib\10.0.19041.0\um\x64"

fizzbuzz.obj: fizzbuzz.asm
	ml64 /Zi /c fizzbuzz.asm

#ml64 fizz.asm /link /subsystem:console /entry:main kernel32.lib

loopexample.exe: loopexample.obj
	link loopexample.obj /subsystem:console /defaultlib:kernel32.lib /defaultlib:user32.lib /defaultlib:msvcrt.lib /entry:main /LIBPATH:"C:\Program Files (x86)\Windows Kits\10\Lib\10.0.19041.0\um\x64"

loopexample.obj: loopexample.asm
	ml64 /c loopexample.asm

loopexample1.exe: loopexample1.obj
	link loopexample1.obj /subsystem:console /defaultlib:kernel32.lib /defaultlib:user32.lib /defaultlib:msvcrt.lib /entry:main /LIBPATH:"C:\Program Files (x86)\Windows Kits\10\Lib\10.0.19041.0\um\x64"	

loopexample1.obj: loopexample1.asm
	ml64 /c loopexample1.asm

clean:
	del hello-msgbox.exe hello-msgbox.obj
	del hello.exe hello.obj
	del fizzbuzz.exe fizzbuzz.obj
