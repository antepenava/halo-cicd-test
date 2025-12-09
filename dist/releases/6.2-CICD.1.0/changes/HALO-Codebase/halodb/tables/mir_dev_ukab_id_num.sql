-- liquibase formatted sql
-- changeset HALODB:1764329697562 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mir_dev_ukab_id_num.sql
-- sqlcl_snapshot src/database/halodb/tables/mir_dev_ukab_id_num.sql:null:1ba5fb9e2b07f8f3783443577c7090d5a168e96d:create

create table halodb.mir_dev_ukab_id_num (
    mir_dev_ukab_id_num_id number not null enable,
    mir_device_info_id     number not null enable,
    ukab_id_num_value      varchar2(50 char),
    last_modified_date     timestamp(6) default current_timestamp,
    entity_id              number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

alter table halodb.mir_dev_ukab_id_num add check ( last_modified_date is not null ) enable;

alter table halodb.mir_dev_ukab_id_num
    add constraint mir_dev_ukab_id_num_last_modified_date_nn check ( last_modified_date is not null ) enable;

alter table halodb.mir_dev_ukab_id_num
    add constraint pk_mir_dev_ukab_id_num primary key ( mir_dev_ukab_id_num_id )
        using index enable;

