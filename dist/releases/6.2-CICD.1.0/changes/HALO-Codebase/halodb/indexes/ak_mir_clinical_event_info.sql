-- liquibase formatted sql
-- changeset HALODB:1764329091462 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\ak_mir_clinical_event_info.sql
-- sqlcl_snapshot src/database/halodb/indexes/ak_mir_clinical_event_info.sql:null:6b0dc115e1303e7c1a6113b7f927ac4c1fbc8a56:create

create unique index halodb.ak_mir_clinical_event_info on
    halodb.mir_clinical_event_info (
        master_id,
        revision,
        entity_id
    );

