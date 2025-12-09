-- liquibase formatted sql
-- changeset HALODB:1764329668888 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_process_master_x_study_reg.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_process_master_x_study_reg.sql:null:f71928e2549110843aa9442c878ba200481e1dfd:create

create table halodb.gom_process_master_x_study_reg (
    id                         number default halo.seq_gom_process_master_x_study_reg_pk.nextval,
    master_id                  number,
    revision                   number,
    study_registration_type    number,
    study_registration_number  varchar2(1000 byte),
    study_registration_country varchar2(30 byte),
    create_time                timestamp(6) default current_timestamp,
    last_modified_date         timestamp(6),
    reg_num_1                  number,
    reg_num_2                  number,
    reg_num_3                  number,
    reg_char255_1              varchar2(4000 char),
    reg_char255_2              varchar2(4000 char),
    reg_char255_3              varchar2(4000 char),
    reg_date_1                 date,
    entity_id                  number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

alter table halodb.gom_process_master_x_study_reg
    add constraint gom_process_master_x_study_reg_id_nn check ( id is not null ) enable;

alter table halodb.gom_process_master_x_study_reg
    add constraint gom_process_master_x_study_reg_id_pk primary key ( id )
        using index enable;

