-- liquibase formatted sql
-- changeset HALODB:1764329255951 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_drug_dict_drg_name_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_drug_dict_drg_name_ver_e.sql:null:240a4f78dfa60e277fb90c12c77ad8783e4cb37d:create

create index halodb.idx_whodd_b_drug_dict_drg_name_ver_e on
    halodb.whodd_b_drug_dict (
        drug_name,
        whodd_b_version_id,
        entity_id
    );

