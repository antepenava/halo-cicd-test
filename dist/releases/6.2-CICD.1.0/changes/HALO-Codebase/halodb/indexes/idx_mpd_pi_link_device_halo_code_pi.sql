-- liquibase formatted sql
-- changeset HALODB:1764329232143 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_link_device_halo_code_pi.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_link_device_halo_code_pi.sql:null:bf88e63742f628619048e147cb49cdf23a7592b4:create

create index halodb.idx_mpd_pi_link_device_halo_code_pi on
    halodb.mpd_pi_link_device (
        halo_code_pi
    );

