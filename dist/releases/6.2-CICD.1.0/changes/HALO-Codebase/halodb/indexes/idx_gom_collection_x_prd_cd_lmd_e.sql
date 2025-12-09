-- liquibase formatted sql
-- changeset HALODB:1764329110629 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_collection_x_prd_cd_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_collection_x_prd_cd_lmd_e.sql:null:4ddf4a32f40eefdfa34dcadca6fcdbda5572f94e:create

create index halodb.idx_gom_collection_x_prd_cd_lmd_e on
    halodb.gom_collection_x_prd (
        last_modified_date,
        entity_id
    );

