-- liquibase formatted sql
-- changeset HALODB:1764329668244 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_process_master_x_assignee.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_process_master_x_assignee.sql:null:313a93b494186e94c036685253c40523cf212252:create

create table halodb.gom_process_master_x_assignee (
    gxa_id             number default halo.gom_process_master_x_assignee_seq.nextval,
    gxa_master_user_id varchar2(255 char) not null enable,
    gxa_master_id      number,
    gxa_revision       number,
    assignment_type_id number default 2 not null enable,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    created_date       timestamp(6) default current_timestamp not null enable,
    last_modified_date timestamp(6) default current_timestamp not null enable
);

alter table halodb.gom_process_master_x_assignee
    add constraint gom_gom_process_master_x_assignee_pk primary key ( gxa_id )
        using index enable;

