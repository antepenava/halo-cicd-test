-- liquibase formatted sql
-- changeset HALODB:1764329272819 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_pharma_prd_pfid_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_pharma_prd_pfid_ver_e.sql:null:219868848134fa4ac2fb8ea032b3f1d86ac430cf:create

create index halodb.idx_whodd_c_pharma_prd_pfid_ver_e on
    halodb.whodd_c_pharma_prod (
        pharma_form_id,
        whodd_c_version_id,
        entity_id
    );

