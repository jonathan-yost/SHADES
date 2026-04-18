See all login attempts:
sudo aureport -l

See all alerts:
sudo aureport -k

See a specific event:
sudo ausearch -a \[event_num\]

Load rule into config:
sudo auditctl \[rule\]

Load a rule file into current config
auditctl -D && auditctl -R /path/to/file
or to pull from the rules folder
sudo augenrules --load

To monitor logs:
watch -n 2 'sudo aureport -k -ts recent'
