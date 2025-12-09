-- liquibase formatted sql
-- changeset HALODB:1764329677007 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\halo_bot_log.sql
-- sqlcl_snapshot src/database/halodb/tables/halo_bot_log.sql:null:d32e0a5cb96e3ca5a3d5c6e27ce3517b9155968f:create

create table halodb.halo_bot_log (
    id           number default halo.halo_bot_log_seq.nextval,
    start_time   timestamp(6),
    end_time     timestamp(6),
    error_desc   varchar2(4000 char),
    parallel_job number,
    entity_id    number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

create unique index halodb.halo_bot_log_pk on
    halodb.halo_bot_log (
        id
    );

alter table halodb.halo_bot_log
    add constraint halo_bot_log_id_nn check ( id is not null ) enable;

alter table halodb.halo_bot_log
    add constraint halo_bot_log_pk
        primary key ( id )
            using index halodb.halo_bot_log_pk enable;

