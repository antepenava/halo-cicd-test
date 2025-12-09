-- liquibase formatted sql
-- changeset HALODB:1764329219774 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_device_identifier.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_device_identifier.sql:null:7c1e5596804c2123ba33f64aef40a8e5fdcf995e:create

create index halodb.idx_mpd_device_identifier on
    halodb.mpd_device (
        device_identifier
    );

