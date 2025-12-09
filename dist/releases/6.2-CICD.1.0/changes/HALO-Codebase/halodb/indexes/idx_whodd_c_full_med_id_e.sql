-- liquibase formatted sql
-- changeset HALODB:1764329264430 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_full_med_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_full_med_id_e.sql:null:3f5b0d0cfc299611c2a403cee431b7099bec6fc1:create

create index halodb.idx_whodd_c_full_med_id_e on
    halodb.whodd_c_full (
        med_id,
        whodd_c_version_id,
        entity_id
    );

