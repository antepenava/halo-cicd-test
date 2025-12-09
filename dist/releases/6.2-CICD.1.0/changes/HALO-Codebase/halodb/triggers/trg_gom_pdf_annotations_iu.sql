-- liquibase formatted sql
-- changeset HALODB:1764329807587 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_pdf_annotations_iu.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_pdf_annotations_iu.sql:null:cf705db770ce85b55715fcc426820f46c27b4d2a:create

create or replace editionable trigger halodb.trg_gom_pdf_annotations_iu before
    insert or update on halodb.gom_pdf_annotations
    for each row
begin
    if inserting then
        if :new.id is null then
            :new.id := halo.gom_pdf_annotations_seq.nextval;
        end if;

        :new.created_date := current_timestamp;
        :new.last_modified_date := current_timestamp;
        :new.entity_id := nvl(
            sys_context('halo_ctx', 'HALO_ENTITY_ID'),
            0
        );
    else
        :new.last_modified_date := current_timestamp;
    end if;
end;
/

alter trigger halodb.trg_gom_pdf_annotations_iu enable;

