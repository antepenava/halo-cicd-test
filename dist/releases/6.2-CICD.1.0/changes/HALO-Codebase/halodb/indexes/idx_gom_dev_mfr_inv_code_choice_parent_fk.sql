-- liquibase formatted sql
-- changeset HALODB:1764329113287 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_dev_mfr_inv_code_choice_parent_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_dev_mfr_inv_code_choice_parent_fk.sql:null:e23759e7459bdc2307e15fe69d7d133da5fa5094:create

create index halodb.idx_gom_dev_mfr_inv_code_choice_parent_fk on
    halodb.gom_dev_mfr_inv_code_choice (
        gom_dev_mfr_inv_id
    );

