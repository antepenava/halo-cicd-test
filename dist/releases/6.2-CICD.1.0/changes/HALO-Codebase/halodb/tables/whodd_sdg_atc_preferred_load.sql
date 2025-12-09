-- liquibase formatted sql
-- changeset HALODB:1764329732778 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_sdg_atc_preferred_load.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_sdg_atc_preferred_load.sql:null:1b61ef5956b28b651f1e5c27c88a840a28fbe950:create

create table halodb.whodd_sdg_atc_preferred_load (
    drug_record_num    varchar2(6 char),
    seq_num1           varchar2(2 char),
    seq_num2           varchar2(5 char),
    atc_lx_id          varchar2(7 char),
    atc_text           varchar2(200 char),
    official_atc_code  varchar2(1 char),
    language_code      varchar2(5 char),
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    last_modified_date timestamp(6) default current_timestamp not null enable,
    short_version      varchar2(20 char)
);

