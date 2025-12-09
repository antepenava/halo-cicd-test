-- liquibase formatted sql
-- changeset HALODB:1764329238442 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sp_link_pi_halo_code_pi.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sp_link_pi_halo_code_pi.sql:null:16e44f0eed3025373d5ad0e409f6d0cb6c248037:create

create index halodb.idx_mpd_sp_link_pi_halo_code_pi on
    halodb.mpd_sp_link_pi (
        halo_code_pi
    );

