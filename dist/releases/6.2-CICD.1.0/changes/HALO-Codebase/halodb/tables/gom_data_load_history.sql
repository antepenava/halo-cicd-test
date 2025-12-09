-- liquibase formatted sql
-- changeset HALODB:1764329647278 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_data_load_history.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_data_load_history.sql:null:2fd8e36b692b84d87292595d4feaa22cd7b85c6d:create

create table halodb.gom_data_load_history (
    loadid                   number,
    user_login_id            varchar2(4000 char),
    starttime                timestamp(6),
    endtime                  timestamp(6),
    status                   varchar2(4000 char),
    inserted                 number,
    updated                  number,
    deleted                  number,
    failed                   number,
    template                 varchar2(4000 char),
    entity_id                number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    gom_data_load_history_id number default ( halo.seq_gom_data_load_history_pk.nextval ) not null enable
)
    parallel;

