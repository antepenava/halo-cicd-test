-- liquibase formatted sql
-- changeset HALODB:1764329101405 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_adr_patient_death_cause_ak.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_adr_patient_death_cause_ak.sql:null:36ab0a9e44f41c5eb884efed9f263fa0fc2a60e4:create

create index halodb.idx_adr_patient_death_cause_ak on
    halodb.gom_e2br3_d_9_2_r (
        master_id,
        revision
    );

