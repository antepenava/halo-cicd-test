-- liquibase formatted sql
-- changeset HALODB:1764329263313 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_full_create_date_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_full_create_date_e.sql:null:75bbf0ba80c143185bc68886f59460cac2a5e500:create

create index halodb.idx_whodd_c_full_create_date_e on
    halodb.whodd_c_full (
        create_date,
        whodd_c_version_id,
        entity_id
    );

