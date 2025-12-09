-- liquibase formatted sql
-- changeset HALODB:1764329098440 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\gom_process_master_x_terr_tid.sql
-- sqlcl_snapshot src/database/halodb/indexes/gom_process_master_x_terr_tid.sql:null:906bb615b2b710fe7923989a96faa35e3c5de5d1:create

create index halodb.gom_process_master_x_terr_tid on
    halodb.gom_process_master_x_territory (
        gxt_territory_id
    );

