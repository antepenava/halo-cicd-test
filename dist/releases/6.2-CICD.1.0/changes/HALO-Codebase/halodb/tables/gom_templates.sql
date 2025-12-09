-- liquibase formatted sql
-- changeset HALODB:1764329672861 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_templates.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_templates.sql:null:508751ce91c5f92b0106445f58dcd88a5cf74c74:create

create table halodb.gom_templates (
    id                 number default halo.gom_templates_seq.nextval,
    filename           varchar2(1020 char) not null enable,
    process_id         number,
    workflow_id        number,
    template_name      varchar2(255 char),
    modified           timestamp(6),
    modified_by        varchar2(255 char),
    template           blob,
    type_id            number,
    last_modified_date timestamp(6) default current_timestamp,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    nullified_date     timestamp(6)
)
    parallel;

create unique index halodb.gom_templates_pk on
    halodb.gom_templates (
        id
    );

alter table halodb.gom_templates
    add constraint gom_templates_id_nn check ( id is not null ) enable;

alter table halodb.gom_templates
    add constraint gom_templates_pk
        primary key ( id )
            using index halodb.gom_templates_pk enable;

