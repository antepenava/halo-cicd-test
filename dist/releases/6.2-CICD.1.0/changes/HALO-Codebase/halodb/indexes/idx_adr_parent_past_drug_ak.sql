-- liquibase formatted sql
-- changeset HALODB:1764329101211 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_adr_parent_past_drug_ak.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_adr_parent_past_drug_ak.sql:null:bd3d96b0801dee9fc24370e14b2a11fb371dbfe9:create

create index halodb.idx_adr_parent_past_drug_ak on
    halodb.gom_e2br3_d_10_8_r (
        master_id,
        revision
    );

