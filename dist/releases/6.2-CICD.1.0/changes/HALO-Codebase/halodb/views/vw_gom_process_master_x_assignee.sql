-- liquibase formatted sql
-- changeset HALODB:1764329904960 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_process_master_x_assignee.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_process_master_x_assignee.sql:null:dbeb0e477b30634369b252ae26f869c5a24fce92:create

create or replace force editionable view halodb.vw_gom_process_master_x_assignee (
    gxa_id,
    gxa_master_user_id,
    gxa_master_id,
    gxa_revision,
    assignment_type_id,
    created_date,
    last_modified_date
) as
    select
        gxa_id,
        gxa_master_user_id,
        gxa_master_id,
        gxa_revision,
        assignment_type_id,
        created_date,
        last_modified_date
   --SRC.ENTITY_ID
    from
        halodb.gom_process_master_x_assignee src
    where
        entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

