-- liquibase formatted sql
-- changeset HALODB:1764329732942 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_sdg_content.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_sdg_content.sql:null:e0a223bc566bac4cca3e9d0e46b841e1d5396e99:create

create table halodb.whodd_sdg_content (
    drug_record_num       varchar2(6 char),
    seq_num1              varchar2(2 char),
    seq_num2              varchar2(5 char),
    drug_name             varchar2(1500 char),
    group_id              varchar2(5 char),
    scope_lx_id           varchar2(3 char),
    ing_count             varchar2(3 char),
    version_first_entered varchar2(20 char),
    version_changed       varchar2(20 char),
    language_code         varchar2(5 char),
    entity_id             number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    last_modified_date    timestamp(6) default current_timestamp not null enable,
    whodd_sdg_content_id  number default halo.seq_whodd_sdg_content_pk.nextval not null enable,
    whodd_sdg_version_id  number not null enable,
    row_hash              number(10, 0)
);

