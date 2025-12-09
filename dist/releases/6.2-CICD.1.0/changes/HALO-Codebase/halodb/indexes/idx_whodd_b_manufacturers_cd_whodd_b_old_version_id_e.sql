-- liquibase formatted sql
-- changeset HALODB:1764329259953 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_manufacturers_cd_whodd_b_old_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_manufacturers_cd_whodd_b_old_version_id_e.sql:null:09f3e8ec5baf9fea5ff3170e88758255fcd842c2:create

create index halodb.idx_whodd_b_manufacturers_cd_whodd_b_old_version_id_e on
    halodb.whodd_b_manufacturers_cd (
        whodd_b_old_version_id,
        entity_id
    );

