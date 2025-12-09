-- liquibase formatted sql
-- changeset HALODB:1764329257195 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_ing_drn_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_ing_drn_ver_e.sql:null:0967cb7d1aee481c957fc3d1ee8db60e4c721382:create

create index halodb.idx_whodd_b_ing_drn_ver_e on
    halodb.whodd_b_ingredients (
        drug_record_number,
        whodd_b_version_id,
        entity_id
    );

