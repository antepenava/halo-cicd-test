-- liquibase formatted sql
-- changeset HALO:1764329070047 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_processes.sql
-- sqlcl_snapshot src/database/halo/views/view_processes.sql:null:129d6a8b76e6fcdcd417ec3baaed7be72c97de71:create

create or replace force editionable view halo.view_processes (
    process,
    process_id
) as
    select
        lv_charval1 process,
        lv_numval1  process_id
    from
        gom_lv
    where
        lv_refid = 14;

