-- liquibase formatted sql
-- changeset HALODB:1764329807416 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_pdf_annotation_extracts_iu.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_pdf_annotation_extracts_iu.sql:null:328ca2ef259a360300f30f886dc6b03eb2a714fa:create

create or replace editionable trigger halodb.trg_gom_pdf_annotation_extracts_iu before
    insert or update on halodb.gom_pdf_annotation_extracts
    for each row
begin
    if inserting then
        if :new.id is null then
            :new.id := halo.gom_pdf_annotation_extracts_seq.nextval;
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

alter trigger halodb.trg_gom_pdf_annotation_extracts_iu enable;

