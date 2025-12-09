-- liquibase formatted sql
-- changeset HALODB:1764329110571 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_collection_x_prd_cd_atc_code_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_collection_x_prd_cd_atc_code_e.sql:null:146bbf70df2845af921d53e5d733b86fbfd58d5a:create

create index halodb.idx_gom_collection_x_prd_cd_atc_code_e on
    halodb.gom_collection_x_prd (
        atc_code,
        entity_id
    );

