-- liquibase formatted sql
-- changeset HALODB:1764329665987 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_pdf_annotation_extracts.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_pdf_annotation_extracts.sql:null:150bbbaaffcdc4edeb3d7857091265afd2f4603b:create

create table halodb.gom_pdf_annotation_extracts (
    id                 number not null enable,
    attachment_id      number not null enable,
    json_response      clob not null enable,
    created_date       timestamp(6) default current_timestamp,
    last_modified_date timestamp(6),
    entity_id          number not null enable,
    key                varchar2(4000 byte)
);

alter table halodb.gom_pdf_annotation_extracts
    add constraint gom_pdf_annotation_extracts_pk primary key ( id,
                                                                entity_id )
        using index enable;

