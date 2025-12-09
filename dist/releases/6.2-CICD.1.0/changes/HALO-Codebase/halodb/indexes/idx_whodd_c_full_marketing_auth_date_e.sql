-- liquibase formatted sql
-- changeset HALODB:1764329264235 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_full_marketing_auth_date_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_full_marketing_auth_date_e.sql:null:4589468eab9f9b98d593913d0c0e3832a6e82d77:create

create index halodb.idx_whodd_c_full_marketing_auth_date_e on
    halodb.whodd_c_full (
        marketing_auth_date,
        whodd_c_version_id,
        entity_id
    );

