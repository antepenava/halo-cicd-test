-- liquibase formatted sql
-- changeset HALODB:1764329233766 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_mp_group_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_mp_group_id.sql:null:f4eb8065d8c39902238ef64932827759a9cb3219:create

create index halodb.idx_mpd_pi_mp_group_id on
    halodb.mpd_pi (
        mpd_mp_group_id
    );

