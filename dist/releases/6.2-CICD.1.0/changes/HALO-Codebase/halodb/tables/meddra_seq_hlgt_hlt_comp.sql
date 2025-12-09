-- liquibase formatted sql
-- changeset HALODB:1764329690850 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_seq_hlgt_hlt_comp.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_seq_hlgt_hlt_comp.sql:null:dc126525d0a70105d6e450921ac6e7654392ca60:create

create table halodb.meddra_seq_hlgt_hlt_comp (
    meddra_version              number(8, 1) not null enable,
    language_code               varchar2(5 char) not null enable,
    h_h_version_date            date not null enable,
    h_h_action_code             varchar2(1 char) not null enable,
    h_h_mod_fld_num             varchar2(20 char),
    hlgt_code                   number not null enable,
    hlt_code                    number not null enable,
    last_modified_date          timestamp(6) default current_timestamp not null enable,
    entity_id                   number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    meddra_seq_hlgt_hlt_comp_id number default halo.seq_meddra_seq_hlgt_hlt_comp_pk.nextval not null enable
);

