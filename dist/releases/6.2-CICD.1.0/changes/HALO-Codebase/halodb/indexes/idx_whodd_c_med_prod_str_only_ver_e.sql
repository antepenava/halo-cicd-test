-- liquibase formatted sql
-- changeset HALODB:1764329271368 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_med_prod_str_only_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_med_prod_str_only_ver_e.sql:null:d33892a6850ba5843b781dac79e2f7be48be97ac:create

create index halodb.idx_whodd_c_med_prod_str_only_ver_e on
    halodb.whodd_c_med_prod (
        str_only,
        whodd_c_version_id,
        entity_id
    );

