-- liquibase formatted sql
-- changeset HALODB:1764329257692 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_ingredients_cd_whodd_b_old_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_ingredients_cd_whodd_b_old_version_id_e.sql:null:82b6b3f528d2676fe388936ae3a3d00799f70087:create

create index halodb.idx_whodd_b_ingredients_cd_whodd_b_old_version_id_e on
    halodb.whodd_b_ingredients_cd (
        whodd_b_old_version_id,
        entity_id
    );

