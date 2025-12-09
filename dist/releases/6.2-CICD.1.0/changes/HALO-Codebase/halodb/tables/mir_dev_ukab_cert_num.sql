-- liquibase formatted sql
-- changeset HALODB:1764329697328 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mir_dev_ukab_cert_num.sql
-- sqlcl_snapshot src/database/halodb/tables/mir_dev_ukab_cert_num.sql:null:3ab5efb8284af71a760f07c96b99dc1ea915d8eb:create

create table halodb.mir_dev_ukab_cert_num (
    mir_dev_ukab_cert_num_id number not null enable,
    mir_device_info_id       number not null enable,
    ukab_cert_num_value      varchar2(50 char),
    last_modified_date       timestamp(6) default current_timestamp,
    entity_id                number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

alter table halodb.mir_dev_ukab_cert_num add check ( last_modified_date is not null ) enable;

alter table halodb.mir_dev_ukab_cert_num
    add constraint mir_dev_ukab_cert_num_last_modified_date_nn check ( last_modified_date is not null ) enable;

alter table halodb.mir_dev_ukab_cert_num
    add constraint pk_mir_dev_ukab_cert_num primary key ( mir_dev_ukab_cert_num_id )
        using index enable;

