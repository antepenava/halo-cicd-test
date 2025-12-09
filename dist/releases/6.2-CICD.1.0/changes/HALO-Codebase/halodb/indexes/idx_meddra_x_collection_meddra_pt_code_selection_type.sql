-- liquibase formatted sql
-- changeset HALODB:1764329202118 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_x_collection_meddra_pt_code_selection_type.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_x_collection_meddra_pt_code_selection_type.sql:null:ab2e5b274af16784cf6daefb83f19b520ae978ef:create

create index halodb.idx_meddra_x_collection_meddra_pt_code_selection_type on
    halodb.meddra_x_collection (
        meddra_pt_code,
        selection_type
    );

