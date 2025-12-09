-- liquibase formatted sql
-- changeset HALODB:1764329207159 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_device_class_ivdr_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_device_class_ivdr_entity_id.sql:null:ec0298e6e0cd6d4d4c03a4671b2c69e15d098a48:create

create index halodb.idx_mir_device_class_ivdr_entity_id on
    halodb.mir_device_class_ivdr (
        entity_id
    );

