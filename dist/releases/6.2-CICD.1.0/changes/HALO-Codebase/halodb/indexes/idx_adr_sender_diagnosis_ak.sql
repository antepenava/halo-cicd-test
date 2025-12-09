-- liquibase formatted sql
-- changeset HALODB:1764329103389 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_adr_sender_diagnosis_ak.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_adr_sender_diagnosis_ak.sql:null:745a039787d4f31030a90e7c5054f349d00f1ae4:create

create index halodb.idx_adr_sender_diagnosis_ak on
    halodb.gom_e2br3_h_3_r (
        master_id,
        revision
    );

