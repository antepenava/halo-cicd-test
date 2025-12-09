-- liquibase formatted sql
-- changeset HALODB:1764329213739 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_patient_info_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_patient_info_entity_id.sql:null:9d97720715a3a7a05f45a9f0662c86764f6c94c7:create

create index halodb.idx_mir_patient_info_entity_id on
    halodb.mir_patient_info (
        entity_id
    );

