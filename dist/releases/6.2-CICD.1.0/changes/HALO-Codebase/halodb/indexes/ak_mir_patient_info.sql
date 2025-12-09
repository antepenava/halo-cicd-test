-- liquibase formatted sql
-- changeset HALODB:1764329092010 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\ak_mir_patient_info.sql
-- sqlcl_snapshot src/database/halodb/indexes/ak_mir_patient_info.sql:null:ca95e6fe1d023c1068cb94907b3ee12afb5206ac:create

create unique index halodb.ak_mir_patient_info on
    halodb.mir_patient_info (
        master_id,
        revision,
        entity_id
    );

