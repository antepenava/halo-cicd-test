-- liquibase formatted sql
-- changeset HALODB:1764329719443 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\translations.sql
-- sqlcl_snapshot src/database/halodb/tables/translations.sql:null:2857d2d3dacfeecd58f41e9024cbee8c356633c5:create

create table halodb.translations (
    source_phrase      varchar2(2000 char),
    source_phrase_esc  varchar2(2000 char),
    source_phrase_len  number,
    source_lang        varchar2(10 char),
    target_phrase      varchar2(2000 char),
    target_lang        varchar2(10 char),
    usage_count        number,
    origin             varchar2(50 char),
    nullified_date     timestamp(6),
    last_modified_date timestamp(6) default current_timestamp,
    entity_id          number default sys_context('halo_ctx', 'HALO_ENTITY_ID'),
    translations_id    number default halo.seq_translations_pk.nextval not null enable
);

