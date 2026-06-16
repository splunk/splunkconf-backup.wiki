> **Note**: 📢 **This Wiki has moved!** The documentation for `splunkconf-backup` is now hosted at: **[https://splunk.github.io/splunkconf-backup/](https://splunk.github.io/splunkconf-backup/)**. This wiki page is no longer being updated.

---


In this mode, once local backups run, they are copied to a mounted directory so that in case of host failure, you have the ability to use backups from the remote location.
As the remote location is supposed to be a traditional FS with no versioning at FS level, splunkconf-backup will include date inside backup names.
Additionally the purging part will also clean up remote backups based on a combination of number of days and maximum size.


