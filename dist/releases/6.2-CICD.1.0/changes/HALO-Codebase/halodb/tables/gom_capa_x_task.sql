-- liquibase formatted sql
-- changeset HALODB:1764329644796 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_capa_x_task.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_capa_x_task.sql:null:6d4b9c52d687a44b09dc27f08fe29e84bbb03db0:create

create table halodb.gom_capa_x_task (
    cxt_id             number default halo.gom_capa_x_task_seq.nextval,
    cxt_capaid         number,
    cxt_taskid         number,
    capa_revision      number default 1 not null enable,
    last_modified_date timestamp(6) default current_timestamp not null enable,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

create unique index halodb.gom_capa_x_task_pk on
    halodb.gom_capa_x_task (
        cxt_id
    );

alter table halodb.gom_capa_x_task
    add constraint gom_capa_x_task_pk
        primary key ( cxt_id )
            using index halodb.gom_capa_x_task_pk enable;

