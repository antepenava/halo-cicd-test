-- liquibase formatted sql
-- changeset HALODB:1764329101337 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_adr_patient_autopsy_ak.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_adr_patient_autopsy_ak.sql:null:fa8eef0e3c3e4d8a89f80932a5fbbcd6a56e8784:create

create index halodb.idx_adr_patient_autopsy_ak on
    halodb.gom_e2br3_d_9_4_r (
        master_id,
        revision
    );

