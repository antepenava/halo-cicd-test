-- liquibase formatted sql
-- changeset HALODB:1764329692657 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_seq_soc_hlgt_comp_load.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_seq_soc_hlgt_comp_load.sql:null:4d290d9429892bba8d105b85d9ccaf0de639bdcd:create

create table halodb.meddra_seq_soc_hlgt_comp_load (
    meddra_version     number(8, 1) not null enable,
    language_code      varchar2(5 char) not null enable,
    s_h_version_date   date not null enable,
    s_h_action_code    varchar2(1 char) not null enable,
    s_h_mod_fld_num    varchar2(20 char),
    soc_code           number not null enable,
    hlgt_code          number not null enable,
    last_modified_date timestamp(6) default current_timestamp not null enable,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

