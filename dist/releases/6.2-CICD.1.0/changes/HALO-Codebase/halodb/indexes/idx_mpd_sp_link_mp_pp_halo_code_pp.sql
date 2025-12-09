-- liquibase formatted sql
-- changeset HALODB:1764329237858 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sp_link_mp_pp_halo_code_pp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sp_link_mp_pp_halo_code_pp.sql:null:ed9820d1f917cbba5e602c3fdcecb5106f809df3:create

create index halodb.idx_mpd_sp_link_mp_pp_halo_code_pp on
    halodb.mpd_sp_link_mp_pp (
        halo_code_pp
    );

