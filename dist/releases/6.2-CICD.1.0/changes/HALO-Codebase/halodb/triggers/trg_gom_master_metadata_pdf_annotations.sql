-- liquibase formatted sql
-- changeset HALODB:1764329805180 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_master_metadata_pdf_annotations.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_master_metadata_pdf_annotations.sql:null:35a21a72201f5358be9802eb29fc6609a9093931:create

create or replace editionable trigger halodb.trg_gom_master_metadata_pdf_annotations after
    insert on halodb.gom_master_metadata
    for each row
begin
    if :new.score_type = 3 then
        halo.gom_pdf_annotations_insert(
            p_source            => 'Metadata',
            p_metadata_id       => :new.id,
            p_master_id         => :new.master_id,
            p_revision          => :new.master_revision,
            p_attachment_id     => null,
            p_dataelement_name  => :new.dataelement_name,
            p_dataelement_value => :new.dataelement_value
        );

    end if;
end;
/

alter trigger halodb.trg_gom_master_metadata_pdf_annotations enable;

