-- liquibase formatted sql
-- changeset HALODB:1764329661940 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_icsr_case_cleanup_list.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_icsr_case_cleanup_list.sql:null:94ba75aa1a753268f4144d658c25562848eb2b20:create

create table halodb.gom_icsr_case_cleanup_list (
    master_id                     number,
    version                       number,
    entity_id                     number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    gom_icsr_case_cleanup_list_id number default ( halo.seq_gom_icsr_case_cleanup_list_pk.nextval ) not null enable
)
    parallel;

alter table halodb.gom_icsr_case_cleanup_list
    add constraint gom_icsr_case_cleanup_list_master_id_nn check ( master_id is not null ) enable;

