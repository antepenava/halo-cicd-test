-- liquibase formatted sql
-- changeset HALODB:1764329650340 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_e2bfda_b_4_k_20_fda_19_r_delete_log.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_e2bfda_b_4_k_20_fda_19_r_delete_log.sql:null:cb4e1f66d6bdb9357e53da26a931ca564144b878:create

create table halodb.gom_e2bfda_b_4_k_20_fda_19_r_delete_log (
    deleted_rowid                   varchar2(20 char),
    deleted_by                      varchar2(60 char),
    session_id                      varchar2(20 char),
    deleted_timestamp               timestamp(6),
    entity_id                       number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    master_id                       number not null enable,
    revision                        number,
    gom_e2bfda_b_4_k_20_fda_19_r_id number not null enable,
    pk                              number default ( halo.seq_gom_e2bfda_b_4_k_20_fda_19_r_delete_log_pk.nextval ) not null enable
)
    parallel;

alter table halodb.gom_e2bfda_b_4_k_20_fda_19_r_delete_log
    add constraint gom_e2bfda_b_4_k_20_fda_19_r_delete_log_deleted_rowid_nn check ( deleted_rowid is not null ) enable;

