#Introduction
In this mode, you have 2 running Linux instances with Splunk deployed
Only one instance is started from a Splunk point of view
On the running instance, backups are rsynced to remote hosts backups directories.

# Requirements
- splunkconf-backup app version 1.6 minimal
- SSH keys set up between 2 hosts
- Splunk deployed with identical versions on both hosts
- disk space for backups on both hosts with extended retention (please tune up splunkconf-backup max disk space setting accordingly) 
- same flows opening 
- external ability to switch over to the backup host (for exampel by updating DNS or by using a LB if applicable) 

# Handover
In case of first host failure, you need to :
- restore latest splunkconf-etc and state backups
- copy/rename latest kvdump with the -toberestored extension (see wiki page)
- start Splunk on secondary host

# Recovery and Split Brain situation
In case you loose first node (for example by electrical power), you may have both nodes start at the same time , creating a conflict (as they are the same Splunk) 
There is no technical way to solve this 100% , the only way to solve it is to take a human decision and stop the instance that is not supposed to be on. 
In case you didnt react (ie choose) in time, the 2 instances will try to stop the other side, leading to unexpected situation
 

# Difference between backup rsync and file rsync
This feature rsync backup files but does NOT do a continuous rsync of files to remote host as doing things has lots of challenges which are already targeted by Splunk Search Head Cluster functionality. 
For reference (see Splunk docs) , SHC need at least 3 nodes either in one site or in 3 sites to solve quorum/split brain issue in a automatic way. 
