-- liquibase formatted sql
-- changeset HALODB:1764329265283 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_full_source_country_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_full_source_country_e.sql:null:a0a1583044ea84a445797b3b3cfca7330716910f:create

create index halodb.idx_whodd_c_full_source_country_e on
    halodb.whodd_c_full (
        source_country,
        whodd_c_version_id,
        entity_id
    );

