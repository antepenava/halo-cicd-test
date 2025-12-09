-- liquibase formatted sql
-- changeset HALODB:1764329704098 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mir_trend.sql
-- sqlcl_snapshot src/database/halodb/tables/mir_trend.sql:null:293239668db0408e2f09802ac1d6dc8bbab518e9:create

create table halodb.mir_trend (
    mir_trend_id           number default halo.seq_mir_trend_pk.nextval not null enable,
    master_id              number not null enable,
    revision               number not null enable,
    identified_date        date,
    desc_narrative         clob,
    analysis_time_period   varchar2(100 char),
    est_trigger_level      varchar2(100 char),
    subm_individually_flag number,
    subm_to_ncas_details   varchar2(100 char),
    created_date           timestamp(6) default current_timestamp not null enable,
    last_modified_date     timestamp(6) default current_timestamp not null enable,
    entity_id              number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.pk_mir_trend_desc on
    halodb.mir_trend (
        mir_trend_id
    );

alter table halodb.mir_trend
    add constraint pk_mir_trend_desc
        primary key ( mir_trend_id )
            using index halodb.pk_mir_trend_desc enable;

