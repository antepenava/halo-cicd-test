-- liquibase formatted sql
-- changeset HALODB:1764329262977 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_full_atc_names_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_full_atc_names_e.sql:null:7e036a2da22ce46466d26a6b82dbf68b2663cad2:create

create index halodb.idx_whodd_c_full_atc_names_e on
    halodb.whodd_c_full (
        atc_names,
        whodd_c_version_id,
        entity_id
    );

