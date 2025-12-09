-- liquibase formatted sql
-- changeset HALODB:1764329660798 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_es.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_es.sql:null:0d9a35455150872d7d366542ecb98a4a64a0854d:create

create table halodb.gom_es (
    es_id               number default halo.gom_es_seq.nextval,
    es_createtime       timestamp(6),
    es_user_id          number,
    es_signing_context  varchar2(2000 char),
    es_master_id        number,
    es_user_login       varchar2(1020 char) not null enable,
    es_complete         number,
    revision            number default 1 not null enable,
    current_revision    number default 1,
    es_completed_time   date,
    es_role             number,
    wf_task_instance_id number,
    entity_id           number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

create unique index halodb.gom_es_pk on
    halodb.gom_es (
        es_id,
        revision
    );

alter table halodb.gom_es
    add constraint gom_es_pk
        primary key ( es_id,
                      revision )
            using index halodb.gom_es_pk enable;

