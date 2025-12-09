-- liquibase formatted sql
-- changeset HALODB:1764329229627 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_prev_dev_prd_slc.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_prev_dev_prd_slc.sql:null:a1aac5b919631a794eabc1038997319f7a14d16c:create

create index halodb.idx_mpd_mp_prev_dev_prd_slc on
    halodb.mpd_mp_prev_dev_prd (
        sender_local_code
    );

