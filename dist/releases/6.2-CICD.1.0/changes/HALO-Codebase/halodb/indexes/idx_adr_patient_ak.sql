-- liquibase formatted sql
-- changeset HALODB:1764329101273 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_adr_patient_ak.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_adr_patient_ak.sql:null:154ba011280f75889577bcb1fc93740fc48546e3:create

create unique index halodb.idx_adr_patient_ak on
    halodb.gom_e2br3_d (
        master_id,
        revision
    );

