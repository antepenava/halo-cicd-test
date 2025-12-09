-- liquibase formatted sql
-- changeset HALODB:1764329260701 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_sub_sub_name_u_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_sub_sub_name_u_ver_e.sql:null:117d504f6b2db1db1b95317601dab1c89fafe471:create

create index halodb.idx_whodd_b_sub_sub_name_u_ver_e on
    halodb.whodd_b_substances ( upper(substance_name),
        whodd_b_version_id,
        entity_id
    );

