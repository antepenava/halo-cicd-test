-- liquibase formatted sql
-- changeset HALODB:1764329197835 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_smq_x_pt_pt_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_smq_x_pt_pt_code.sql:null:2c2423a257709066c01759c418c8b325a7d16d15:create

create index halodb.idx_meddra_smq_x_pt_pt_code on
    halodb.meddra_smq_x_pt (
        pt_code
    );

