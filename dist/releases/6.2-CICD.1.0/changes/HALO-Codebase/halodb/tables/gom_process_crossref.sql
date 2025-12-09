-- liquibase formatted sql
-- changeset HALODB:1764329666922 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_process_crossref.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_process_crossref.sql:null:63fda410aef903936f9e2e93493aebafb79acee3:create

create table halodb.gom_process_crossref (
    master_id         number not null enable,
    master_revision   number not null enable,
    study_list        varchar2(4000 char),
    product_list      varchar2(4000 char),
    orgentity_list    varchar2(4000 char),
    territory_list    varchar2(4000 char),
    custom_1          varchar2(255 char),
    custom_2          varchar2(255 char),
    custom_3          varchar2(255 char),
    custom_4          varchar2(255 char),
    custom_5          varchar2(255 char),
    page_id           varchar2(10 char),
    crossref_id       number default halo.gom_process_crossref_seq.nextval not null enable,
    child_sequence_no number,
    entity_id         number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

create unique index halodb.gom_master_crossref_pk on
    halodb.gom_process_crossref (
        crossref_id
    );

alter table halodb.gom_process_crossref
    add constraint gom_master_crossref_pk
        primary key ( crossref_id )
            using index halodb.gom_master_crossref_pk enable;

