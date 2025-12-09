-- liquibase formatted sql
-- changeset HALODB:1764329263920 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_full_drug_record_num_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_full_drug_record_num_e.sql:null:11ae73ca8a56557ef69bed6c1743de3a9f52fbd5:create

create index halodb.idx_whodd_c_full_drug_record_num_e on
    halodb.whodd_c_full (
        drug_record_num,
        whodd_c_version_id,
        entity_id
    );

