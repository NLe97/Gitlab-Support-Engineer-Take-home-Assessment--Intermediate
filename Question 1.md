# 1. Write a Ruby or Bash script that will print usernames of all users on a Linux system together with their home directories. Here's some example output:

gitlab:/home/gitlab 

nobody:/nonexistent

.

.

Each line is a concatenation of a username, the colon character (:), and the home directory path for that username. Your script should output such a line for each user on the system.

For Mac OS we have to use the `dscl` command with `-list` in order to list all users on MacOS because if we go the route of reading the `/etc/passwd` file to see get user information like on Linux OS, we will not get all the user information accurately, MacOS uses Directory Services hence dscl command.
```
#!/bin/bash

# Get list of users and their home directories using dscl
user_list=$(dscl . -list /Users | grep -v '^_' | while read user; do printf "%s:%s\n" "$user" "$(dscl . -read "/Users/$user" NFSHomeDirectory | awk '{print $NF}')"; done)

# Print the list of users and their home directories
echo "$user_list"
```
Output
```
benle:/Users/benle
daemon:/var/root
nobody:/var/empty
root:/private/var/root
```

For Linux OS use the following script:

```
#!/bin/bash

# Loop through each user on the system
while IFS=: read -r username _ _ _ homedir _; do
    # Print username and home directory path
    echo "$username:$homedir"
done < /etc/passwd
```
Example Output when running this Script on MacOS: (it's listing services and the description found in the /etc/passwd file on my MacOS)
```
nobody:Unprivileged User
root:System Administrator
daemon:System Services
_uucp:Unix to Unix Copy Protocol
_taskgated:Task Gate Daemon
_networkd:Network Services
_installassistant:Install Assistant
_lp:Printing Services
_postfix:Postfix Mail Server
_scsd:Service Configuration Service
_ces:Certificate Enrollment Service
_appstore:Mac App Store Service
_mcxalr:MCX AppLaunch
_appleevents:AppleEvents Daemon
_geod:Geo Services Daemon
_devdocs:Developer Documentation
_sandbox:Seatbelt
_mdnsresponder:mDNSResponder
_ard:Apple Remote Desktop
_www:World Wide Web Server
_eppc:Apple Events User
_cvs:CVS Server
_svn:SVN Server
_mysql:MySQL Server
_sshd:sshd Privilege separation
_qtss:QuickTime Streaming Server
_cyrus:Cyrus Administrator
_mailman:Mailman List Server
_appserver:Application Server
_clamav:ClamAV Daemon
_amavisd:AMaViS Daemon
_jabber:Jabber XMPP Server
_appowner:Application Owner
_windowserver:WindowServer
_spotlight:Spotlight
_tokend:Token Daemon
_securityagent:SecurityAgent
_calendar:Calendar
_teamsserver:TeamsServer
_update_sharing:Update Sharing
_installer:Installer
_atsserver:ATS Server
_ftp:FTP Daemon
_unknown:Unknown User
_softwareupdate:Software Update Service
_coreaudiod:Core Audio Daemon
_screensaver:Screensaver
_locationd:Location Daemon
_trustevaluationagent:Trust Evaluation Agent
_timezone:AutoTimeZoneDaemon
_lda:Local Delivery Agent
_cvmsroot:CVMS Root
_usbmuxd:iPhone OS Device Helper
_dovecot:Dovecot Administrator
_dpaudio:DP Audio
_postgres:PostgreSQL Server
_krbtgt:Kerberos Ticket Granting Ticket
_kadmin_admin:Kerberos Admin Service
_kadmin_changepw:Kerberos Change Password Service
_devicemgr:Device Management Server
_webauthserver:Web Auth Server
_netbios:NetBIOS
_warmd:Warm Daemon
_dovenull:Dovecot Authentication
_netstatistics:Network Statistics Daemon
_avbdeviced:Ethernet AVB Device Daemon
_krb_krbtgt:Open Directory Kerberos Ticket Granting Ticket
_krb_kadmin:Open Directory Kerberos Admin Service
_krb_changepw:Open Directory Kerberos Change Password Service
_krb_kerberos:Open Directory Kerberos
_krb_anonymous:Open Directory Kerberos Anonymous
_assetcache:Asset Cache Service
_coremediaiod:Core Media IO Daemon
_launchservicesd:_launchservicesd
_iconservices:IconServices
_distnote:DistNote
_nsurlsessiond:NSURLSession Daemon
_displaypolicyd:Display Policy Daemon
_astris:Astris Services
_krbfast:Kerberos FAST Account
_gamecontrollerd:Game Controller Daemon
_mbsetupuser:Setup User
_ondemand:On Demand Resource Daemon
_xserverdocs:macOS Server Documents Service
_wwwproxy:WWW Proxy
_mobileasset:MobileAsset User
_findmydevice:Find My Device Daemon
_datadetectors:DataDetectors
_captiveagent:captiveagent
_ctkd:ctkd Account
_applepay:applepay Account
_hidd:HID Service User
_cmiodalassistants:CoreMedia IO Assistants User
_analyticsd:Analytics Daemon
_fpsd:FPS Daemon
_timed:Time Sync Daemon
_nearbyd:Proximity and Ranging Daemon
_reportmemoryexception:ReportMemoryException
_driverkit:DriverKit
_diskimagesiod:DiskImages IO Daemon
_logd:Log Daemon
_appinstalld:App Install Daemon
_installcoordinationd:Install Coordination Daemon
_demod:Demo Daemon
_rmd:Remote Management Daemon
_accessoryupdater:Accessory Update Daemon
_knowledgegraphd:Knowledge Graph Daemon
_coreml:CoreML Services
_sntpd:SNTP Server Daemon
_trustd:trustd
_mmaintenanced:mmaintenanced
_darwindaemon:Darwin Daemon
_notification_proxy:Notification Proxy
_avphidbridge:Apple Virtual Platform HID Bridge
_biome:Biome
_backgroundassets:Background Assets Service
_mobilegestalthelper:MobileGestaltHelper
_audiomxd:Audio and MediaExperience Daemon
_terminusd:Terminus
_neuralengine:AppleNeuralEngine
_eligibilityd:OS Eligibility Daemon
_oahd:OAH Daemon
```

# Source: 

* bash script basics shebang: https://phoenixnap.com/kb/shebang-bash
* bash while loop: https://www.cyberciti.biz/faq/bash-while-loop/
* read command with -r flag: https://ioflood.com/blog/bash-read-man-page-using-the-linux-read-command/#:~:text=Advanced%20Use%20Cases%20for%20the%20Bash%20'read'%20Command&text=The%20%2Dr%20option%20prevents%20backslashes,and%20trailing%20whitespaces%20are%20preserved.
* IFS: https://www.cyberciti.biz/faq/unix-linux-bash-while-read-function-define-ifs-delimiter/
* command subsitution: https://www.gnu.org/software/bash/manual/html_node/Command-Substitution.html
* dscl Command: https://ss64.com/mac/dscl.html
* grep command with -v flag: https://www.cyberciti.biz/faq/grep-in-bash/