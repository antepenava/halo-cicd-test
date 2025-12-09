-- liquibase formatted sql
-- changeset HALODB:1764329644039 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_attachment_annotations.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_attachment_annotations.sql:null:05a06635c74891a0d4d6f4292a2441cdf5a6f96c:create

create table halodb.gom_attachment_annotations (
    annotationid                  varchar2(40 byte) default null,
    documentid                    number,
    user_id                       varchar2(255 byte),
    annot_text                    varchar2(4000 byte),
    xfdfstring                    varchar2(4000 byte),
    create_time                   timestamp(6) default current_timestamp,
    last_modified_date            timestamp(6),
    entity_id                     number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    gom_attachment_annotations_id number default ( halo.seq_gom_attachment_annotations_pk.nextval ) not null enable
);

alter table halodb.gom_attachment_annotations add primary key ( annotationid )
    using index enable;

