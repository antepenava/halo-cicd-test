-- liquibase formatted sql
-- changeset HALODB:1764329265096 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_full_seq_num2_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_full_seq_num2_e.sql:null:63f36a63f5b3095fbaee0cb7939bf8eba6ef5c8c:create

create index halodb.idx_whodd_c_full_seq_num2_e on
    halodb.whodd_c_full (
        seq_num2,
        whodd_c_version_id,
        entity_id
    );

