-- liquibase formatted sql
-- changeset HALODB:1764329690916 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_seq_hlgt_hlt_comp_delete_log.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_seq_hlgt_hlt_comp_delete_log.sql:null:16c5b9a12b8e1bf6bacf8cba2a3787653fbadbb6:create

create table halodb.meddra_seq_hlgt_hlt_comp_delete_log (
    pk                          number default ( halo.seq_meddra_seq_hlgt_hlt_comp_delete_log_pk.nextval ) not null enable,
    meddra_seq_hlgt_hlt_comp_id number not null enable,
    deleted_rowid               varchar2(20 char),
    deleted_by                  varchar2(60 char),
    session_id                  varchar2(20 char),
    deleted_timestamp           timestamp(6),
    entity_id                   number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

alter table halodb.meddra_seq_hlgt_hlt_comp_delete_log
    add constraint meddra_seq_hlgt_hlt_comp_delete_log_deleted_rowid_nn check ( deleted_rowid is not null ) enable;

