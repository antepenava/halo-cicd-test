-- liquibase formatted sql
-- changeset HALODB:1764329663623 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_master_action.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_master_action.sql:null:aacfa394f366938293b05c309d7958b38c33211e:create

create table halodb.gom_master_action (
    id                       number default halo.gom_master_action_seq.nextval
        constraint gom_master_action_id_nn not null enable,
    master_id                number,
    argus_case_num           varchar2(30 char),
    argus_seq_num            number,
    item_group_id            number,
    action_type_id           number,
    item_responsible_user_id number,
    action_status_id         number,
    action_description       varchar2(1500 char),
    item_open_date           date,
    item_due_date            date,
    item_completion_date     date,
    last_modified_date       timestamp(6) default current_timestamp not null enable,
    nullified_date           timestamp(6),
    entity_id                number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.idx_gom_master_action_pk on
    halodb.gom_master_action (
        id
    );

alter table halodb.gom_master_action
    add constraint cns_gom_master_action_master_id_nn check ( master_id is not null ) enable;

alter table halodb.gom_master_action
    add constraint cns_gom_master_action_pk
        primary key ( id )
            using index halodb.idx_gom_master_action_pk enable;

