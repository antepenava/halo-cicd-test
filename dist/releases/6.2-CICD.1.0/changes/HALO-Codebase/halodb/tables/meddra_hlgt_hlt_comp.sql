-- liquibase formatted sql
-- changeset HALODB:1764329688698 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_hlgt_hlt_comp.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_hlgt_hlt_comp.sql:null:4481a01f59f31b9134601a98eedc59cbe6d2f8eb:create

create table halodb.meddra_hlgt_hlt_comp (
    meddra_version          number(8, 1) not null enable,
    language_code           varchar2(5 char) not null enable,
    hlgt_code               number(8, 0) not null enable,
    hlt_code                number(8, 0) not null enable,
    last_modified_date      timestamp(6) default current_timestamp not null enable,
    entity_id               number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    meddra_hlgt_hlt_comp_id number default ( halo.seq_meddra_hlgt_hlt_comp_pk.nextval ) not null enable
)
    parallel;

