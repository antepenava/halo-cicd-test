-- liquibase formatted sql
-- changeset HALODB:1764329667871 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_process_master_temp_audit.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_process_master_temp_audit.sql:null:953fcf029bd22a7aeb09b9cd618716b49ecef509:create

create table halodb.gom_process_master_temp_audit (
    master_id                        number not null enable,
    master_lastchanged               timestamp(6),
    master_createtime                timestamp(6),
    master_orgentity_id              number,
    master_product_id                number,
    master_study_id                  number,
    master_title                     varchar2(2000 char),
    master_description               varchar2(4000 char),
    master_wf_id                     number,
    master_notes                     varchar2(2000 char),
    master_duedate                   date,
    master_type                      number,
    master_coreprocess               number,
    master_parent_id                 number,
    master_orgentity_dest_id         number,
    master_user_id                   varchar2(255 char),
    revision                         number,
    current_revision                 number,
    audit_seq                        number not null enable,
    old_new                          varchar2(3 char) not null enable,
    audit_user                       varchar2(255 char),
    audit_timestamp                  timestamp(6),
    master_url                       varchar2(2000 char),
    master_snippets                  varchar2(4000 char),
    master_approved_revision         number,
    master_deactivated               number,
    master_priority                  number,
    master_priority_override         number,
    source_system_ref                varchar2(500 char),
    master_status_comments           varchar2(4000 char),
    master_status                    number,
    master_created_by                varchar2(255 char),
    master_summary                   clob,
    master_contents                  clob,
    master_workflow_complete         number,
    entity_id                        number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    local_language_code              varchar2(2 byte),
    received_from_email              varchar2(1000 char),
    gom_process_master_temp_audit_id number default ( halo.seq_gom_process_master_temp_audit_pk.nextval ) not null enable
)
    parallel;

