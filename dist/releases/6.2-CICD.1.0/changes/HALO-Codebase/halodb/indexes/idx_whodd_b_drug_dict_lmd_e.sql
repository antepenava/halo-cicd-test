-- liquibase formatted sql
-- changeset HALODB:1764329256248 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_drug_dict_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_drug_dict_lmd_e.sql:null:4c421cc39b883dfdd28d948de8e2183a71105bcc:create

create index halodb.idx_whodd_b_drug_dict_lmd_e on
    halodb.whodd_b_drug_dict (
        last_modified_date,
        entity_id
    );

