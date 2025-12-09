-- liquibase formatted sql
-- changeset HALODB:1764329719506 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\translations_load.sql
-- sqlcl_snapshot src/database/halodb/tables/translations_load.sql:null:631e4c86f6153fd4fe7ed262abb3f9ac656796b0:create

create table halodb.translations_load (
    source_phrase      varchar2(2000 char),
    source_phrase_esc  varchar2(2000 char),
    source_phrase_len  number,
    source_lang        varchar2(10 char),
    target_phrase      varchar2(2000 char),
    target_lang        varchar2(10 char),
    usage_count        number,
    origin             varchar2(50 char),
    last_modified_date timestamp(6) default current_timestamp,
    entity_id          number default sys_context('halo_ctx', 'HALO_ENTITY_ID')
);

