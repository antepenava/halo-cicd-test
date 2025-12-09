-- liquibase formatted sql
-- changeset HALODB:1764329740321 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_attachment_created.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_attachment_created.sql:null:b35c4fe7cfc0500f15d818f5d0e52ed24961736d:create

create or replace editionable trigger halodb.trg_gom_attachment_created before
    insert on halodb.gom_attachment /* https://insife.atlassian.net/browse/HLP-5497 */
    for each row
begin
    if :new.created_date is null then
        :new.created_date := current_timestamp;
    end if;
exception
    when others then
        null;
end;
/

alter trigger halodb.trg_gom_attachment_created enable;

