-- liquibase formatted sql
-- changeset HALODB:1764329256306 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_drug_dict_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_drug_dict_pk.sql:null:e46ced5ceefa1087ed9041cd9a9ce8d490a90f46:create

create unique index halodb.idx_whodd_b_drug_dict_pk on
    halodb.whodd_b_drug_dict (
        whodd_b_drug_dict_id
    );

