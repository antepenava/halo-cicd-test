-- liquibase formatted sql
-- changeset HALODB:1764329888023 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_capa_x_group.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_capa_x_group.sql:null:fe3d59961081e4a4dc19240a9be88ec66608f358:create

create or replace force editionable view halodb.vw_gom_capa_x_group (
    cxg_id,
    cxg_capaid,
    cxg_groupid,
    capa_revision,
    last_modified_date,
    entity_id
) as
    select
        src.cxg_id,
        src.cxg_capaid,
        src.cxg_groupid,
        src.capa_revision,
        src.last_modified_date,
        src.entity_id
    from
        halodb.gom_capa_x_group src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

