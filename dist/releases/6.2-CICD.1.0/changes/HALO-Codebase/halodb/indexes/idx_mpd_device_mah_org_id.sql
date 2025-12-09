-- liquibase formatted sql
-- changeset HALODB:1764329219899 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_device_mah_org_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_device_mah_org_id.sql:null:e1a8707a0650773b0bc679d58b29765c345d5677:create

create index halodb.idx_mpd_device_mah_org_id on
    halodb.mpd_device (
        mah_org_id
    );

