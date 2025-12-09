-- liquibase formatted sql
-- changeset HALODB:1764329098502 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\gom_process_master_x_territory_con.sql
-- sqlcl_snapshot src/database/halodb/indexes/gom_process_master_x_territory_con.sql:null:b5821cf82c091550e846a1e6d3cacd45fe98d0f3:create

create unique index halodb.gom_process_master_x_territory_con on
    halodb.gom_process_master_x_territory (
        gxt_master_id,
        gxt_territory_id,
        gxt_revision,
        entity_id
    );

