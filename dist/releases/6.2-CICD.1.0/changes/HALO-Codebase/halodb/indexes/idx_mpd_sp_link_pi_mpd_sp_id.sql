-- liquibase formatted sql
-- changeset HALODB:1764329238654 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sp_link_pi_mpd_sp_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sp_link_pi_mpd_sp_id.sql:null:588e933406a9cc27b22276d00e98942985fdf632:create

create index halodb.idx_mpd_sp_link_pi_mpd_sp_id on
    halodb.mpd_sp_link_pi (
        mpd_sp_id
    );

