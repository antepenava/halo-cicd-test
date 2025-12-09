-- liquibase formatted sql
-- changeset HALODB:1764329649309 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_doc_temp.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_doc_temp.sql:null:79dd75373f231e2beaf8f0d55f312393e20bd28b:create

create table halodb.gom_doc_temp (
    filename        varchar2(200 char),
    adr_number      varchar2(50 char),
    document_data   blob,
    documentid      varchar2(100 char),
    entity_id       number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    gom_doc_temp_id number default ( halo.seq_gom_doc_temp_pk.nextval ) not null enable
)
    parallel;

