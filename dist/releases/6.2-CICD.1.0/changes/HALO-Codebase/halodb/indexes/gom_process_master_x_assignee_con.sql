-- liquibase formatted sql
-- changeset HALODB:1764329097938 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\gom_process_master_x_assignee_con.sql
-- sqlcl_snapshot src/database/halodb/indexes/gom_process_master_x_assignee_con.sql:null:fdf7360930000fef505cb5f2f221ba45173e849a:create

create unique index halodb.gom_process_master_x_assignee_con on
    halodb.gom_process_master_x_assignee (
        gxa_master_id,
        gxa_revision,
        gxa_master_user_id,
        entity_id
    );

