-- liquibase formatted sql
-- changeset HALODB:1764329664050 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_med_concepts.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_med_concepts.sql:null:8c3b550b080d280672599e614e209c338264b4eb:create

create table halodb.gom_med_concepts (
    gom_med_concepts_id number default halo.seq_gom_med_concepts_pk.nextval not null enable,
    master_id           number,
    revision            number,
    term_id             varchar2(20 char),
    term                varchar2(100 char),
    term_scope          varchar2(6 char),
    meddra_version      varchar2(8 char),
    term_level          varchar2(4 char),
    source_system_ref   varchar2(60 char),
    is_ae               number,
    mq_version          varchar2(20 char),
    created_date        timestamp(6) default on null current_timestamp not null enable,
    entity_id           number default 1,
    last_modified_date  timestamp(6) default on null current_timestamp not null enable
);

alter table halodb.gom_med_concepts add primary key ( gom_med_concepts_id )
    using index enable;

