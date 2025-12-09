-- liquibase formatted sql
-- changeset HALODB:1764329208910 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_device_info_gmdn_cts_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_device_info_gmdn_cts_entity_id.sql:null:3a3255a21debd2bf608be185f28f2c3edc6b7101:create

create index halodb.idx_mir_device_info_gmdn_cts_entity_id on
    halodb.mir_device_info_gmdn_cts (
        entity_id
    );

