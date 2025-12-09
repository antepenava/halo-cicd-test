-- liquibase formatted sql
-- changeset HALODB:1764329287254 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\mpd_pi_link_mp_halo_codes_pi_mp.sql
-- sqlcl_snapshot src/database/halodb/indexes/mpd_pi_link_mp_halo_codes_pi_mp.sql:null:285408fd0cab60c423d99ef3443dc9e091282d84:create

create index halodb.mpd_pi_link_mp_halo_codes_pi_mp on
    halodb.mpd_pi_link_mp (
        halo_code_pi,
        halo_code_mp
    );

