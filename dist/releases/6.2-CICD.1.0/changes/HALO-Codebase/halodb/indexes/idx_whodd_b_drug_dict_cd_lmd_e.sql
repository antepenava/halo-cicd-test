-- liquibase formatted sql
-- changeset HALODB:1764329255611 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_drug_dict_cd_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_drug_dict_cd_lmd_e.sql:null:39317710c7c6d86d8c84a1b74ff2850b59e1c06b:create

create index halodb.idx_whodd_b_drug_dict_cd_lmd_e on
    halodb.whodd_b_drug_dict_cd (
        last_modified_date,
        entity_id
    );

