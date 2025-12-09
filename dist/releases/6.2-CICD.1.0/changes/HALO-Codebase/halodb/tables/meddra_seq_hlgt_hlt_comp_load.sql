-- liquibase formatted sql
-- changeset HALODB:1764329690991 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_seq_hlgt_hlt_comp_load.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_seq_hlgt_hlt_comp_load.sql:null:434209d248dcb66a6dc41f5c781e613a0e691aa7:create

create table halodb.meddra_seq_hlgt_hlt_comp_load (
    meddra_version     number(8, 1) not null enable,
    language_code      varchar2(5 char) not null enable,
    h_h_version_date   date not null enable,
    h_h_action_code    varchar2(1 char) not null enable,
    h_h_mod_fld_num    varchar2(20 char),
    hlgt_code          number not null enable,
    hlt_code           number not null enable,
    last_modified_date timestamp(6) default current_timestamp not null enable,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

