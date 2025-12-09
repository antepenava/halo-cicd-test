-- liquibase formatted sql
-- changeset HALO:1764329021447 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\gom_rmm.sql
-- sqlcl_snapshot src/database/halo/views/gom_rmm.sql:null:078c0481cebe097d1e85bf028e8750e86a66d43e:create

create or replace force editionable view halo.gom_rmm (
    current_revision,
    rmm_id,
    revision,
    page_id
) as
    select
        child_current_revision,
        child_id,
        child_revision,
        page_id
    from
        gom_process_child
    where
        page_id = 54
with check option;

