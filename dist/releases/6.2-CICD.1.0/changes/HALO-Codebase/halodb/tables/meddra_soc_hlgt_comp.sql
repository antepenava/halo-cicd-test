-- liquibase formatted sql
-- changeset HALODB:1764329694269 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_soc_hlgt_comp.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_soc_hlgt_comp.sql:null:637881f7f959e9c144eee13c241fd1a0ba54a752:create

create table halodb.meddra_soc_hlgt_comp (
    meddra_version          number(8, 1) not null enable,
    language_code           varchar2(5 char) not null enable,
    soc_code                number(8, 0) not null enable,
    hlgt_code               number(8, 0) not null enable,
    last_modified_date      timestamp(6) default current_timestamp not null enable,
    entity_id               number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    meddra_soc_hlgt_comp_id number default ( halo.seq_meddra_soc_hlgt_comp_pk.nextval ) not null enable
)
    parallel;

