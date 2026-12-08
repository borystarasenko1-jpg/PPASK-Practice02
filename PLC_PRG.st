PROGRAM PLC_PRG
VAR
    startButton1     : BOOL := FALSE;
    startButton2     : BOOL := FALSE;
    startButton3     : BOOL := FALSE;
    stopButton       : BOOL := FALSE;
    emergencyStop    : BOOL := FALSE;
    motorReady       : BOOL := TRUE;
    resetAlarm       : BOOL := FALSE;
    resetStartCount  : BOOL := FALSE;
    motorRunning     : BOOL := FALSE;
    alarmActive      : BOOL := FALSE;
    prevMotorRunning : BOOL := FALSE;
    startCount       : INT  := 0;
END_VAR

(* Practical work 2, variant 2: motor control, three start buttons *)
(* Block 0: manual reset of the start counter *)
IF resetStartCount THEN
    startCount := 0;
END_IF;

(* Block 1: emergency stop has the highest priority *)
IF emergencyStop THEN
    motorRunning := FALSE;
    alarmActive := TRUE;
ELSE
    IF resetAlarm THEN
        alarmActive := FALSE;
    END_IF;

(* Block 2: stop / start logic, start needs all three buttons *)
    IF stopButton OR alarmActive THEN
        motorRunning := FALSE;
    ELSIF startButton1 AND startButton2 AND startButton3 AND motorReady AND (startCount < 5) THEN
        motorRunning := TRUE;
    END_IF;
END_IF;

(* Block 3: count rising edge of motorRunning *)
IF motorRunning AND NOT prevMotorRunning THEN
    startCount := startCount + 1;
END_IF;
prevMotorRunning := motorRunning;
END_PROGRAM
