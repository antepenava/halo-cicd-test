-- liquibase formatted sql
-- changeset HALODB:1764329689157 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_hlt_pref_comp.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_hlt_pref_comp.sql:null:ff16597d822d354e0fe14b0034e13c52f75c3ef2:create

create table halodb.meddra_hlt_pref_comp (
    meddra_version          number(8, 1) not null enable,
    language_code           varchar2(5 char) not null enable,
    hlt_code                number(8, 0) not null enable,
    pt_code                 number(8, 0) not null enable,
    last_modified_date      timestamp(6) default current_timestamp not null enable,
    entity_id               number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    meddra_hlt_pref_comp_id number default ( halo.seq_meddra_hlt_pref_comp_pk.nextval ) not null enable
)
    parallel;

