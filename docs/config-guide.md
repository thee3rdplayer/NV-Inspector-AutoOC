NVIDIA Inspector Auto OC – Quick Config Guide
Guide for safely tweaking GPU overclock offsets and Task Scheduler triggers.
1. GPU Offsets

apply-oc.bat example:

"C:\Programs\NV\Inspector\nvidiaInspector.exe" ^
 -setBaseClockOffset:0,0,135 ^
 -setMemoryClockOffset:0,0,526 ^
 -setVoltageOffset:0,0,-106250 ^
 -forcePState:0,2


Core Offset (-setBaseClockOffset): GPU ID, P-State, MHz offset

Memory Offset (-setMemoryClockOffset): same pattern

Voltage Offset (-setVoltageOffset): microvolts (-106250 = –106.25 mV)

Increment slowly and test stability.

2. Task Scheduler Triggers

ApplyOC.xml example:

<LogonTrigger>
  <Enabled>true</Enabled>
  <Delay>PT5S</Delay>
</LogonTrigger>


<Delay> → delay after logon (PT5S = 5 seconds)

To run at system startup, use <BootTrigger> instead

<RunOnlyIfNetworkAvailable> → optional gating by network availability

3. Adding Your Windows SID (Required)

The XML task must contain your own SID, not the example one.
Your repo should ship the XML with:

<UserId>REPLACE_WITH_YOUR_SID</UserId>


To get your SID:

PowerShell

whoami /user


Copy the SID value and replace REPLACE_WITH_YOUR_SID in the XML before importing it.

4. Safety

Back up your GPU settings

Don’t distribute NVIDIA Inspector binaries

Test offsets slowly; monitor temperatures

Comment batch/XML files for clarity