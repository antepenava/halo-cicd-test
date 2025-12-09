-- liquibase formatted sql
-- changeset HALODB:1764329218889 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_device_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_device_delete_log_entity_id.sql:null:6014ce2d23d8942ffb3b7bdea65e2e3578862f6a:create

create index halodb.idx_mpd_device_delete_log_entity_id on
    halodb.mpd_device_delete_log (
        entity_id
    );

