-- liquibase formatted sql
-- changeset HALODB:1764329270037 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_med_prod_drug_code_search_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_med_prod_drug_code_search_ver_e.sql:null:9358ecfbd13071e5a9086edd54e974694ec4b655:create

create index halodb.idx_whodd_c_med_prod_drug_code_search_ver_e on
    halodb.whodd_c_med_prod (
        drug_code_search,
        whodd_c_version_id,
        entity_id
    );

