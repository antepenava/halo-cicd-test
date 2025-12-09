-- liquibase formatted sql
-- changeset HALODB:1764329091587 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\ak_mir_device_class_ivdr.sql
-- sqlcl_snapshot src/database/halodb/indexes/ak_mir_device_class_ivdr.sql:null:c15787fed9b8ad39e4aa06e81ff6445693c2bd80:create

create unique index halodb.ak_mir_device_class_ivdr on
    halodb.mir_device_class_ivdr (
        master_id,
        revision,
        entity_id
    );

