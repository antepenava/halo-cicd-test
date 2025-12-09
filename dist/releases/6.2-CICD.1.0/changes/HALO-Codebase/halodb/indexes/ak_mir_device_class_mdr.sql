-- liquibase formatted sql
-- changeset HALODB:1764329091648 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\ak_mir_device_class_mdr.sql
-- sqlcl_snapshot src/database/halodb/indexes/ak_mir_device_class_mdr.sql:null:3051b9db22b0d50f51ba487672a9faa5ab0254d2:create

create unique index halodb.ak_mir_device_class_mdr on
    halodb.mir_device_class_mdr (
        master_id,
        revision,
        entity_id
    );

