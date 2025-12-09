-- liquibase formatted sql
-- changeset HALODB:1764329257631 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_ingredients_cd_whodd_b_new_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_ingredients_cd_whodd_b_new_version_id_e.sql:null:6121cd49251c38b06a9daf7f36c65450a58cb2ae:create

create index halodb.idx_whodd_b_ingredients_cd_whodd_b_new_version_id_e on
    halodb.whodd_b_ingredients_cd (
        whodd_b_new_version_id,
        entity_id
    );

