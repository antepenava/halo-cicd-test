-- liquibase formatted sql
-- changeset HALODB:1764329101532 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_adr_patient_past_drug_ak.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_adr_patient_past_drug_ak.sql:null:ac1ef3d436f61af706d1e382dc23c1857637380e:create

create index halodb.idx_adr_patient_past_drug_ak on
    halodb.gom_e2br3_d_8_r (
        master_id,
        revision
    );

