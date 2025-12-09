-- liquibase formatted sql
-- changeset HALODB:1764329732545 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_sdg_atc_preferred.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_sdg_atc_preferred.sql:null:324b5d3d3a260ef722002a8def4efd613f681e2f:create

create table halodb.whodd_sdg_atc_preferred (
    drug_record_num            varchar2(6 char),
    seq_num1                   varchar2(2 char),
    seq_num2                   varchar2(5 char),
    atc_lx_id                  varchar2(7 char),
    atc_text                   varchar2(200 char),
    official_atc_code          varchar2(1 char),
    language_code              varchar2(5 char),
    entity_id                  number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    last_modified_date         timestamp(6) default current_timestamp not null enable,
    whodd_sdg_atc_preferred_id number default halo.seq_whodd_sdg_atc_preferred_pk.nextval not null enable,
    whodd_sdg_version_id       number not null enable,
    row_hash                   number(10, 0)
);

