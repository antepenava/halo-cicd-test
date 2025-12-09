-- liquibase formatted sql
-- changeset HALODB:1764329691431 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_seq_hlt_pref_comp_load.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_seq_hlt_pref_comp_load.sql:null:76e7672cca7954854b88ef4c81535f2ab2be1d0a:create

create table halodb.meddra_seq_hlt_pref_comp_load (
    meddra_version     number(8, 1) not null enable,
    language_code      varchar2(5 char) not null enable,
    h_p_version_date   date not null enable,
    h_p_action_code    varchar2(1 char) not null enable,
    h_p_mod_fld_num    varchar2(20 char),
    hlt_code           number not null enable,
    pt_code            number not null enable,
    last_modified_date timestamp(6) default current_timestamp not null enable,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

