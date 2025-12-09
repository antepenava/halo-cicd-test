-- liquibase formatted sql
-- changeset HALODB:1764329219842 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_device_identifier_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_device_identifier_u.sql:null:abdf5ba033d894b1d4713af5564824db0573b47b:create

create index halodb.idx_mpd_device_identifier_u on
    halodb.mpd_device ( upper(device_identifier) );

