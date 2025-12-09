-- liquibase formatted sql
-- changeset HALODB:1764329110810 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_collection_x_prd_cd_who_drug_code_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_collection_x_prd_cd_who_drug_code_e.sql:null:db58f24f73451f93b6516cb7fdbfd2d68eb78f4e:create

create index halodb.idx_gom_collection_x_prd_cd_who_drug_code_e on
    halodb.gom_collection_x_prd (
        who_drug_code,
        entity_id
    );

