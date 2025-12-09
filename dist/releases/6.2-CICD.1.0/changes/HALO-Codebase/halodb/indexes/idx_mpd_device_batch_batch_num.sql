-- liquibase formatted sql
-- changeset HALODB:1764329218148 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_device_batch_batch_num.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_device_batch_batch_num.sql:null:cdee27e1febfd508d722e485ae0659ba5b398ebd:create

create index halodb.idx_mpd_device_batch_batch_num on
    halodb.mpd_device_batch (
        batch_num
    );

