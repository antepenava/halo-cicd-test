-- liquibase formatted sql
-- changeset HALODB:1764329643863 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_attachment.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_attachment.sql:null:1bf309de2db5dc25ec398a580e919d2b244bcd4a:create

create table halodb.gom_attachment (
    id                   number not null enable,
    master_id            number,
    revision             number,
    object_store_ref_key varchar2(500 char),
    filename             varchar2(256 char),
    title                varchar2(500 char),
    description          varchar2(2000 char),
    author               varchar2(200 char),
    comments             varchar2(2000 char),
    related_narrative    clob,
    last_modified_date   timestamp(6) default current_timestamp,
    is_primary           number(1, 0),
    doc_case_json        clob,
    created_date         timestamp(6) default current_timestamp,
    keywords             varchar2(2000 char),
    entity_id            number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    file_size            number,
    reference_notes      varchar2(200 char)
)
    parallel;

create unique index halodb.pk_gom_attachment on
    halodb.gom_attachment (
        id
    );

alter table halodb.gom_attachment
    add constraint gom_attachment_master_id_nn check ( master_id is not null ) enable;

alter table halodb.gom_attachment
    add constraint gom_attachment_revision_nn check ( revision is not null )
        enable novalidate;

alter table halodb.gom_attachment
    add constraint pk_gom_attachment
        primary key ( id )
            using index halodb.pk_gom_attachment enable;

