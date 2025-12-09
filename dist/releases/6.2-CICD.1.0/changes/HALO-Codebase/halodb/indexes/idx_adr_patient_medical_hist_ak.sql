-- liquibase formatted sql
-- changeset HALODB:1764329101471 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_adr_patient_medical_hist_ak.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_adr_patient_medical_hist_ak.sql:null:686d6fcbe952e2c9aa22f165254d1da882f7d2e7:create

create index halodb.idx_adr_patient_medical_hist_ak on
    halodb.gom_e2br3_d_7_1_r (
        master_id,
        revision
    );

