-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329966269 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_process_master_x_study_reg.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_process_master_x_study_reg.sql:null:c15df9eb164390b234002c350add38e810c86f90:create

create or replace force editionable view interface_datamart.vw_gom_process_master_x_study_reg (
    id,
    master_id,
    revision,
    create_time,
    reg_char255_1,
    reg_char255_2,
    reg_char255_3,
    reg_date_1,
    reg_num_1,
    reg_num_2,
    reg_num_3,
    study_registration_country,
    study_registration_number,
    study_registration_type,
    last_modified_date,
    source_rowid
) as
    select
        src.id,
        src.master_id,
        src.revision,
        src.create_time,
        src.reg_char255_1,
        src.reg_char255_2,
        src.reg_char255_3,
        src.reg_date_1,
        src.reg_num_1,
        src.reg_num_2,
        src.reg_num_3,
        src.study_registration_country,
        src.study_registration_number,
        src.study_registration_type,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_gom_process_master_x_study_reg src;

