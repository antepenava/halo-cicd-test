-- liquibase formatted sql
-- changeset HALODB:1764329138484 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_process_master_x_territory_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_process_master_x_territory_entity_id.sql:null:706e6b77ac5178d900f07c7aed92ba75724132b4:create

create index halodb.idx_gom_process_master_x_territory_entity_id on
    halodb.gom_process_master_x_territory (
        entity_id
    );

