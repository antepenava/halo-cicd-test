-- liquibase formatted sql
-- changeset HALODB:1764329661695 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_goals_performance.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_goals_performance.sql:null:21a75a86f5a224d601bd9fe002f1733fe10dda74:create

create table halodb.gom_goals_performance (
    id             number default halo.gom_goals_performance_seq.nextval,
    goal_id        number,
    goal_comments  varchar2(4000 byte),
    perf_jan_notes varchar2(255 byte),
    perf_feb_notes varchar2(255 byte),
    perf_mar_notes varchar2(255 byte),
    perf_apr_notes varchar2(255 byte),
    perf_may_notes varchar2(255 byte),
    perf_jun_notes varchar2(255 byte),
    perf_jul_notes varchar2(255 byte),
    perf_aug_notes varchar2(255 byte),
    perf_sep_notes varchar2(255 byte),
    perf_oct_notes varchar2(255 byte),
    perf_nov_notes varchar2(255 byte),
    perf_dec_notes varchar2(255 byte),
    user_id        number,
    master_id      number,
    revision       number,
    objectives_id  number,
    entity_id      number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

alter table halodb.gom_goals_performance
    add constraint gom_goals_performance_pk primary key ( id )
        using index enable;

