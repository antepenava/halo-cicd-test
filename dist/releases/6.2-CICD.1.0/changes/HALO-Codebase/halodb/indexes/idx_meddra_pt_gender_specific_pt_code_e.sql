-- liquibase formatted sql
-- changeset HALODB:1764329184881 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_pt_gender_specific_pt_code_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_pt_gender_specific_pt_code_e.sql:null:93cef9e2f72b976e9f78247ee27d05f580de1d74:create

create index halodb.idx_meddra_pt_gender_specific_pt_code_e on
    halodb.meddra_pt_gender_specific (
        pt_code,
        entity_id
    );

