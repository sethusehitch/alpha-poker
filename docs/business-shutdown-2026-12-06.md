# Alpha Poker shutdown preparation

Seth authorized the business teardown and retained recovery storage up to $5/month.
AWS account 134748918426, us-west-2: alpha-poker-prototype is stopped. Manual snapshot
alpha-poker-retirement-20261206 is available, source matches the instance, disk 80 GB.
Snapshot metadata was verified; no restore test was performed. The stopped instance
and attached static IP still exist and must not be reported as fully canceled.

This source selects retire_instance=true, removes instance/static IP/attachment/
public ports/apex/www from desired state, and keeps the Route 53 zone and external
manual snapshots outside destruction. Existing resource addresses move state-only
to indexed addresses before removal. Both ordinary and retired configurations remain
possible explicitly. The provider is fenced to the correct account.

Terraform validate and the offline retirement test pass. This is not a live deletion
plan. Original Terraform state is local under the historical AlphaSchool checkout;
macOS denies access to that path, including an elevated host-shell attempt. Do not
create another authoritative state or import over that unseen state. Restore access,
verify no concurrent writer, prepare a fresh plan from the original state on current
reviewed main, and review exact actions before permanent deletion. Retain recovery
snapshot verification and reconcile any writes between initial snapshot and stop.
No instance, IP, DNS or original application data was deleted by this source change.
