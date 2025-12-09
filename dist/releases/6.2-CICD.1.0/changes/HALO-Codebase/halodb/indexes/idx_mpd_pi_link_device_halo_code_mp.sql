-- liquibase formatted sql
-- changeset HALODB:1764329232081 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_link_device_halo_code_mp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_link_device_halo_code_mp.sql:null:b0dc8cfa5d6ad40b313d62f75aec0b7ea6702686:create

create index halodb.idx_mpd_pi_link_device_halo_code_mp on
    halodb.mpd_pi_link_device (
        halo_code_device
    );

