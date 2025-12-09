-- liquibase formatted sql
-- changeset HALODB:1764329732459 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_sdg.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_sdg.sql:null:9aced51e17ce60fba93fa7d06d369c42bd078cfb:create

create table halodb.whodd_sdg (
    group_id              number,
    group_name            varchar2(100 char),
    description           varchar2(600 char),
    notes                 varchar2(300 char),
    parent_group_id       number,
    version_first_entered varchar2(15 char),
    version_changed       varchar2(15 char),
    language_code         varchar2(5 char),
    entity_id             number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    last_modified_date    timestamp(6) default current_timestamp not null enable,
    count_mp              number,
    count_mp_cum          number,
    whodd_sdg_id          number default halo.seq_whodd_sdg_pk.nextval not null enable,
    whodd_sdg_version_id  number not null enable,
    row_hash              number(10, 0)
);

