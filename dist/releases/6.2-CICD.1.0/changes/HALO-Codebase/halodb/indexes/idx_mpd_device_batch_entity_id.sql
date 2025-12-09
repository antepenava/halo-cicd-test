-- liquibase formatted sql
-- changeset HALODB:1764329218540 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_device_batch_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_device_batch_entity_id.sql:null:960b50182123af08c33dcc2ff80dae8583a0a76b:create

create index halodb.idx_mpd_device_batch_entity_id on
    halodb.mpd_device_batch (
        entity_id
    );

