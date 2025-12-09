-- liquibase formatted sql
-- changeset HALODB:1764329264301 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_full_marketing_auth_num_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_full_marketing_auth_num_e.sql:null:1f79279705ea11baab7ef9bb7ea0746d573e6d68:create

create index halodb.idx_whodd_c_full_marketing_auth_num_e on
    halodb.whodd_c_full (
        marketing_auth_num,
        whodd_c_version_id,
        entity_id
    );

