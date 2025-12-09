-- liquibase formatted sql
-- changeset HALODB:1764329226420 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_pharm_form_part_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_pharm_form_part_u.sql:null:ae8c0e594d27b97f2be0618bc9f5b7d04e06676d:create

create index halodb.idx_mpd_mp_pharm_form_part_u on
    halodb.mpd_mp (
        pharm_form_part
    );

