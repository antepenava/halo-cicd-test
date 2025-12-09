-- liquibase formatted sql
-- changeset HALODB:1764329098369 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\gom_process_master_x_terr_idx1.sql
-- sqlcl_snapshot src/database/halodb/indexes/gom_process_master_x_terr_idx1.sql:null:c07f55e1aeb2c2251e0cdaa4e73743c15fe54292:create

create index halodb.gom_process_master_x_terr_idx1 on
    halodb.gom_process_master_x_territory (
        gxt_master_id,
        gxt_revision
    );

