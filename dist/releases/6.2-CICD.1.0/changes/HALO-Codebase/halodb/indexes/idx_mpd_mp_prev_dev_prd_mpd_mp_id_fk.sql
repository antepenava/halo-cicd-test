-- liquibase formatted sql
-- changeset HALODB:1764329229569 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_prev_dev_prd_mpd_mp_id_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_prev_dev_prd_mpd_mp_id_fk.sql:null:c80862c8a43bc434424525c75baa3e7a98ba26ca:create

create index halodb.idx_mpd_mp_prev_dev_prd_mpd_mp_id_fk on
    halodb.mpd_mp_prev_dev_prd (
        mpd_mp_id
    );

