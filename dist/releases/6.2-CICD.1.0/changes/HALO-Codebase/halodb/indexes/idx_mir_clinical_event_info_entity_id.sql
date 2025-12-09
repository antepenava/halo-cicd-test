-- liquibase formatted sql
-- changeset HALODB:1764329204016 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_clinical_event_info_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_clinical_event_info_entity_id.sql:null:fcea4abef799d4e3e8c55727dd7e81588a3527be:create

create index halodb.idx_mir_clinical_event_info_entity_id on
    halodb.mir_clinical_event_info (
        entity_id
    );

