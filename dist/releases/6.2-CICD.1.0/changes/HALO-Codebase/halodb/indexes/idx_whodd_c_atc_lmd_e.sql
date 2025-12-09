-- liquibase formatted sql
-- changeset HALODB:1764329262200 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_atc_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_atc_lmd_e.sql:null:2f0a4b48e27d4c6625a4553589e379d0beb2fda4:create

create index halodb.idx_whodd_c_atc_lmd_e on
    halodb.whodd_c_atc (
        last_modified_date,
        entity_id
    );

