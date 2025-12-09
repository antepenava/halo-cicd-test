-- liquibase formatted sql
-- changeset HALODB:1764329096221 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\gom_capa_x_task_con.sql
-- sqlcl_snapshot src/database/halodb/indexes/gom_capa_x_task_con.sql:null:4788ac77c1d8b9ccefdc5d4592571cc3b1c523a6:create

create unique index halodb.gom_capa_x_task_con on
    halodb.gom_capa_x_task (
        cxt_capaid,
        cxt_taskid,
        capa_revision,
        entity_id
    );

