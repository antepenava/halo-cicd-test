-- liquibase formatted sql
-- changeset HALODB:1764329250276 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_record_series_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_record_series_entity_id.sql:null:705d48bb67cbf9f759de49a56a8666908560f6e4:create

create index halodb.idx_record_series_entity_id on
    halodb.record_series (
        entity_id
    );

