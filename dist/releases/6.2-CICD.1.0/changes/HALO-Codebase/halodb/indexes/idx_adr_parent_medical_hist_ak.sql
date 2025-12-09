-- liquibase formatted sql
-- changeset HALODB:1764329101148 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_adr_parent_medical_hist_ak.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_adr_parent_medical_hist_ak.sql:null:7cc97e5e2c0db4f891ea2c485bbde24069e147b9:create

create index halodb.idx_adr_parent_medical_hist_ak on
    halodb.gom_e2br3_d_10_7_1_r (
        master_id,
        revision
    );

