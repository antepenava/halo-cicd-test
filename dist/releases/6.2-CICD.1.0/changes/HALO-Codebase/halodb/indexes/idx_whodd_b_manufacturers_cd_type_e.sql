-- liquibase formatted sql
-- changeset HALODB:1764329259834 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_manufacturers_cd_type_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_manufacturers_cd_type_e.sql:null:6176613360a1a2da4cfd3c346c7dbba263705fe4:create

create index halodb.idx_whodd_b_manufacturers_cd_type_e on
    halodb.whodd_b_manufacturers_cd (
        cd_type,
        entity_id
    );

