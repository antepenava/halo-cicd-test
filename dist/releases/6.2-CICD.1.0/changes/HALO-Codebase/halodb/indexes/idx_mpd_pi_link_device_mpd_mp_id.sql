-- liquibase formatted sql
-- changeset HALODB:1764329232202 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_link_device_mpd_mp_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_link_device_mpd_mp_id.sql:null:254581f347dd654eaef4527282129b5f5943423c:create

create index halodb.idx_mpd_pi_link_device_mpd_mp_id on
    halodb.mpd_pi_link_device (
        mpd_device_id
    );

