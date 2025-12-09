-- liquibase formatted sql
-- changeset HALODB:1764329691274 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_seq_hlt_pref_comp.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_seq_hlt_pref_comp.sql:null:e54c38a0e888e40626d5dfa9a202ad474959fd3c:create

create table halodb.meddra_seq_hlt_pref_comp (
    meddra_version              number(8, 1) not null enable,
    language_code               varchar2(5 char) not null enable,
    h_p_version_date            date not null enable,
    h_p_action_code             varchar2(1 char) not null enable,
    h_p_mod_fld_num             varchar2(20 char),
    hlt_code                    number not null enable,
    pt_code                     number not null enable,
    last_modified_date          timestamp(6) default current_timestamp not null enable,
    entity_id                   number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    meddra_seq_hlt_pref_comp_id number default halo.seq_meddra_seq_hlt_pref_comp_pk.nextval not null enable
);

