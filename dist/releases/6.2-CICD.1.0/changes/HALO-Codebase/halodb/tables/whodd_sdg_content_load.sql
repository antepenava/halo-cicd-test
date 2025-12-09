-- liquibase formatted sql
-- changeset HALODB:1764329733232 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_sdg_content_load.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_sdg_content_load.sql:null:f68d4a76369711db40f5f9be35807388ac637f04:create

create table halodb.whodd_sdg_content_load (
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
    short_version         varchar2(20 char)
);

