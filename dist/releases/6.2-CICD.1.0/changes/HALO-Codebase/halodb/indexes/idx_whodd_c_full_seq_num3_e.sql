-- liquibase formatted sql
-- changeset HALODB:1764329265157 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_full_seq_num3_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_full_seq_num3_e.sql:null:cf9ce2795a46207df82419454b99ffdc8232c9a5:create

create index halodb.idx_whodd_c_full_seq_num3_e on
    halodb.whodd_c_full (
        seq_num3,
        whodd_c_version_id,
        entity_id
    );

