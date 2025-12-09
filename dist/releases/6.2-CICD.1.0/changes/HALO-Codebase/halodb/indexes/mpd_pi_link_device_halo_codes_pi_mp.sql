-- liquibase formatted sql
-- changeset HALODB:1764329287193 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\mpd_pi_link_device_halo_codes_pi_mp.sql
-- sqlcl_snapshot src/database/halodb/indexes/mpd_pi_link_device_halo_codes_pi_mp.sql:null:6ca508b19cebe87d992b9aacbfcdce601b55c43e:create

create index halodb.mpd_pi_link_device_halo_codes_pi_mp on
    halodb.mpd_pi_link_device (
        halo_code_pi,
        halo_code_device
    );

