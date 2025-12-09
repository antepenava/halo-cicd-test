-- liquibase formatted sql
-- changeset HALODB:1764329667204 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_process_master.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_process_master.sql:null:823e8dffa41b9336242ee7d17bfcc814580b5418:create

create table halodb.gom_process_master (
    master_id                number default halo.gom_process_master_seq.nextval,
    master_lastchanged       timestamp(6),
    master_createtime        timestamp(6) default current_timestamp,
    master_orgentity_id      number,
    master_product_id        number,
    master_study_id          number,
    master_title             varchar2(2000 char),
    master_description       varchar2(4000 char),
    master_wf_id             number,
    master_duedate           date,
    master_type              number,
    master_coreprocess       number not null
        enable novalidate,
    master_parent_id         number,
    master_orgentity_dest_id number,
    master_user_id           varchar2(255 char),
    revision                 number default 1,
    current_revision         number,
    master_workflow_complete number,
    master_url               varchar2(2000 char),
    master_snippets          varchar2(4000 char),
    master_approved_revision number default 0 not null enable,
    master_deactivated       number default 0 not null enable,
    master_priority          number,
    master_contents          clob,
    master_priority_override number,
    master_notes             clob,
    source_system_ref        varchar2(500 char),
    master_summary           clob,
    master_created_by        varchar2(255 char),
    master_status            number,
    master_status_comments   varchar2(4000 char),
    last_modified_date       timestamp(6) default current_timestamp,
    master_factorylocked     number(1, 0),
    entity_id                number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    nullification_reason     varchar2(4000 byte),
    api_nullified_date       timestamp(6) generated always as (
        case master_deactivated
            when 1 then
                greatest(
                    nvl(master_createtime, master_lastchanged),
                    nvl(master_lastchanged, master_createtime)
                )
        end
    ) virtual,
    api_modified_date        timestamp(6) generated always as ( nvl(master_lastchanged, master_createtime) ) virtual,
    api_last_modified_date   timestamp(6) generated always as ( coalesce(last_modified_date, master_lastchanged, master_createtime) )
    virtual,
    local_language_code      varchar2(2 byte),
    received_from_email      varchar2(1000 char),
    gom_process_master_id    number default halo.seq_gom_process_master_pk.nextval not null
        enable novalidate
)
    parallel;

create unique index halodb.idx_gpm_pk on
    halodb.gom_process_master (
        master_id,
        revision
    );

alter table halodb.gom_process_master
    add constraint cns_gom_process_master_master_id_nn check ( master_id is not null ) enable;

alter table halodb.gom_process_master
    add constraint cns_gom_process_master_revision_nn check ( revision is not null ) enable;

alter table halodb.gom_process_master
    add constraint gom_process_master_last_modified_date_nn check ( last_modified_date is not null ) enable;

alter table halodb.gom_process_master
    add constraint gom_process_master_master_wf_id_nn check ( master_wf_id is not null )
        enable novalidate;

alter table halodb.gom_process_master
    add constraint pk_gom_process_master
        primary key ( master_id,
                      revision )
            using index halodb.idx_gpm_pk enable;

