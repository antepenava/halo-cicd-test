-- liquibase formatted sql
-- changeset HALODB:1764329642746 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_activity_reg.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_activity_reg.sql:null:ef32b9628dc5133f537bdbb18605ff328bfa6124:create

create table halodb.gom_activity_reg (
    activity_id          number default halo.gom_activity_reg_seq.nextval,
    activity_date        date,
    entity_id            number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ),
    activity_description varchar2(255 char),
    createtime           timestamp(6) default current_timestamp,
    master_id            number,
    user_id              number,
    activity_length      number,
    project_id           number,
    last_modified_date   timestamp(6) default current_timestamp not null enable,
    org_entity_id        number
)
    parallel;

create unique index halodb.gom_activity_reg_pk on
    halodb.gom_activity_reg (
        activity_id
    );

alter table halodb.gom_activity_reg
    add constraint gom_activity_reg_master_id_nn check ( master_id is not null ) enable;

alter table halodb.gom_activity_reg
    add constraint gom_activity_reg_pk
        primary key ( activity_id )
            using index halodb.gom_activity_reg_pk enable;

