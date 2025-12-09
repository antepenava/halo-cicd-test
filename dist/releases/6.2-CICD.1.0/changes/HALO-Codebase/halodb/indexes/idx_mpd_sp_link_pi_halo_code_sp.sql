-- liquibase formatted sql
-- changeset HALODB:1764329238511 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sp_link_pi_halo_code_sp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sp_link_pi_halo_code_sp.sql:null:0eee49ed592c6cdb277152d44939280e25afe0a4:create

create index halodb.idx_mpd_sp_link_pi_halo_code_sp on
    halodb.mpd_sp_link_pi (
        halo_code_sp
    );

