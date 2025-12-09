-- liquibase formatted sql
-- changeset HALODB:1764329219510 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_device_devid_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_device_devid_last_modified_date.sql:null:8f762da972b757813e9e6016adde71b59b3a9073:create

create index halodb.idx_mpd_device_devid_last_modified_date on
    halodb.mpd_device_devid (
        last_modified_date
    );

