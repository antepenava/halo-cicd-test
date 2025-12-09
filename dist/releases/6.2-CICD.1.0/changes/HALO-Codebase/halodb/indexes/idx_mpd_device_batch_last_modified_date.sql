-- liquibase formatted sql
-- changeset HALODB:1764329218601 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_device_batch_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_device_batch_last_modified_date.sql:null:ec33dae94150e4bbb79da557af9c091f6e0b3d48:create

create index halodb.idx_mpd_device_batch_last_modified_date on
    halodb.mpd_device_batch (
        last_modified_date
    );

