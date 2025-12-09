-- liquibase formatted sql
-- changeset HALODB:1764329666089 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_pdf_annotations.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_pdf_annotations.sql:null:62d2f86a2c3abb8d21aeb7dfad887d2d312fd2b2:create

create table halodb.gom_pdf_annotations (
    id                     number not null enable,
    source                 varchar2(200 char) not null enable,
    master_id              number not null enable,
    revision               number not null enable,
    object_store_ref_key   varchar2(500 char) not null enable,
    filename               varchar2(256 char) not null enable,
    attachment_id          number,
    annotation_color_r     varchar2(20 char),
    annotation_color_g     varchar2(20 char),
    annotation_color_b     varchar2(20 char),
    annotation_page        number,
    annotation_coordinates varchar2(200 char),
    metadata_id            number,
    metadata_status        varchar2(200 char),
    application_page_id    number,
    dataelement_name       varchar2(256 char),
    created_date           timestamp(6) default current_timestamp,
    last_modified_date     timestamp(6),
    entity_id              number not null enable,
    annotation_string      clob
);

alter table halodb.gom_pdf_annotations
    add constraint gom_pdf_annotations_pk primary key ( id,
                                                        entity_id )
        using index enable;

