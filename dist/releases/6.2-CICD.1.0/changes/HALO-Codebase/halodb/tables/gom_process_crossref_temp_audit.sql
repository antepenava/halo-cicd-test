-- liquibase formatted sql
-- changeset HALODB:1764329667053 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_process_crossref_temp_audit.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_process_crossref_temp_audit.sql:null:bd5950b3040c67000bbfa93670ad6f04f8254777:create

create table halodb.gom_process_crossref_temp_audit (
    master_id                          number not null enable,
    master_revision                    number,
    study_list                         varchar2(4000 char),
    product_list                       varchar2(4000 char),
    orgentity_list                     varchar2(4000 char),
    territory_list                     varchar2(4000 char),
    custom_1                           varchar2(255 char),
    custom_2                           varchar2(255 char),
    custom_3                           varchar2(255 char),
    custom_4                           varchar2(255 char),
    custom_5                           varchar2(255 char),
    page_id                            varchar2(10 char),
    audit_seq                          number,
    old_new                            varchar2(3 char),
    audit_user                         varchar2(255 char),
    audit_timestamp                    timestamp(6),
    crossref_id                        number,
    child_sequence_no                  number,
    entity_id                          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    gom_process_crossref_temp_audit_id number default ( halo.seq_gom_process_crossref_temp_audit_pk.nextval ) not null enable
)
    parallel;

