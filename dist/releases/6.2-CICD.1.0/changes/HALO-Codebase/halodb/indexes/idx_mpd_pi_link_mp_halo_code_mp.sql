-- liquibase formatted sql
-- changeset HALODB:1764329232646 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_link_mp_halo_code_mp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_link_mp_halo_code_mp.sql:null:2bf267d70cb19bc1321d0d6f7f55cb97d36f0b55:create

create index halodb.idx_mpd_pi_link_mp_halo_code_mp on
    halodb.mpd_pi_link_mp (
        halo_code_mp
    );

