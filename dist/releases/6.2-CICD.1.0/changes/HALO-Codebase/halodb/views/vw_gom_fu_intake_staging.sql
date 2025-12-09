-- liquibase formatted sql
-- changeset HALODB:1764329898875 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_fu_intake_staging.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_fu_intake_staging.sql:null:604c12ba653948bbc6d4ed5bb9b614658404f810:create

create or replace force editionable view halodb.vw_gom_fu_intake_staging (
    pk,
    collection_id,
    table_name,
    label,
    columnname,
    sql_stmt,
    "UPDATE",
    existing,
    follow_up,
    accepted,
    entity_id
) as
    select
        pk,
        collection_id,
        table_name,
        label,
        columnname,
        sql_stmt,
        "UPDATE",
        existing,
        follow_up,
        accepted,
        src.entity_id
    from
        halodb.gom_fu_intake_staging src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

