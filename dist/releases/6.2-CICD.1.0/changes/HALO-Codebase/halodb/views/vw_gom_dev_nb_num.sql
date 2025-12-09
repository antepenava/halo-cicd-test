-- liquibase formatted sql
-- changeset HALODB:1764329891368 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_dev_nb_num.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_dev_nb_num.sql:null:a74b6384e5d30e92277472c787e8b376b21348bb:create

create or replace force editionable view halodb.vw_gom_dev_nb_num (
    gom_dev_nb_num_id,
    gom_e2br3_g_k_device_id,
    nb_num_value,
    dev_nb_type_id,
    last_modified_date,
    created_date,
    entity_id
) as
    select
        src.gom_dev_nb_num_id,
        src.gom_e2br3_g_k_device_id,
        src.nb_num_value,
        src.dev_nb_type_id,
        src.last_modified_date,
        src.created_date,
        src.entity_id
    from
        halodb.gom_dev_nb_num src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

