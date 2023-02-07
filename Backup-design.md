splunkconf-backup app design : 

* minimize backup size by excluding data that can be either rebuilt or redownloaded from other source + leveraging compression
* maximize backup consistency by either using API or trying to detect data changing during backups (and use retry + warm logic)
* minimize ressource impact on host and on Splunk service
* each backup is independant from the previous, no database , purge mean just deleting backup file.
* purge by removing older backups while keeping global backup size under configured limit + protecting latest backup
* default app with no config should just start automatically doing backups over the next hour with no specific configuration
* ability to copy backups externally either to remote FS (mounted FS, network transfer over scp/rsync) or object store (leveraging versioning in that case)
* autoconfiguration for remote object store in AWS/GCP via tags/metadata
* ability to restore to the same recovery point as time where backups were done should work with minimal effort
* optimized logging of backup operation so that they can be searched easily via SPL
* monitoring console checks to warm on failures (error and disk starvation issues) and allow integration with alerting systems via alert_action framework (things may/will break...)
* dashboard to give consolidated view in a distributed env 

![backup lifecycle](https://github.com/splunk/splunkconf-backup/blob/main/docs/backup-lifecycle.png)

As a side effect of theses design decision, backups were not stored in a git repo because even if that would allow leveraging some nice feature of git, that would also increase risk of backups completely failing, notably du to disk size increase and cleanup challenges  