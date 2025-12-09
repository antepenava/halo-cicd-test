-- liquibase formatted sql
-- changeset HALODB:1764329171899 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_map_reported_device_mpd_pi_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_map_reported_device_mpd_pi_id.sql:null:4cd9d0cb3e85f01622268119b7b305edaba04282:create

create index halodb.idx_map_reported_device_mpd_pi_id on
    halodb.map_reported_device (
        mpd_pi_id
    );

