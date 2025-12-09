-- liquibase formatted sql
-- changeset HALODB:1764329237915 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sp_link_mp_pp_halo_code_sp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sp_link_mp_pp_halo_code_sp.sql:null:fac1ae0e388fae16366626573254487a615e6ee4:create

create index halodb.idx_mpd_sp_link_mp_pp_halo_code_sp on
    halodb.mpd_sp_link_mp_pp (
        halo_code_sp
    );

