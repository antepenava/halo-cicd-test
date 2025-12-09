-- liquibase formatted sql
-- changeset HALODB:1764329905295 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_process_master_x_study_reg.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_process_master_x_study_reg.sql:null:6ed46163300f38921ce30274b5a8a6c4a5844f3f:create

create or replace force editionable view halodb.vw_gom_process_master_x_study_reg (
    id,
    master_id,
    revision,
    study_registration_type,
    study_registration_number,
    study_registration_country,
    create_time,
    last_modified_date,
    reg_num_1,
    reg_num_2,
    reg_num_3,
    reg_char255_1,
    reg_char255_2,
    reg_char255_3,
    reg_date_1,
    entity_id
) as
    select
        id,
        master_id,
        revision,
        study_registration_type,
        study_registration_number,
        study_registration_country,
        create_time,
        last_modified_date,
        reg_num_1,
        reg_num_2,
        reg_num_3,
        reg_char255_1,
        reg_char255_2,
        reg_char255_3,
        reg_date_1,
        src.entity_id
    from
        halodb.gom_process_master_x_study_reg src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

