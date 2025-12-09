-- liquibase formatted sql
-- changeset HALODB:1764329232720 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_link_mp_halo_code_pi.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_link_mp_halo_code_pi.sql:null:54044b0013dde1daf1631105850c236414dd10e6:create

create index halodb.idx_mpd_pi_link_mp_halo_code_pi on
    halodb.mpd_pi_link_mp (
        halo_code_pi
    );

