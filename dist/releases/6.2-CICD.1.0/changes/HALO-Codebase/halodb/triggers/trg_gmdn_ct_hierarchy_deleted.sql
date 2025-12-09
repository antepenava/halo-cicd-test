-- liquibase formatted sql
-- changeset HALODB:1764329736465 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gmdn_ct_hierarchy_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gmdn_ct_hierarchy_deleted.sql:null:1792249d8a0b15c157905ead324faa0dd4d7f60c:create

create or replace editionable trigger halodb.trg_gmdn_ct_hierarchy_deleted before
    delete on halodb.gmdn_ct_hierarchy
    for each row
begin
    insert into gmdn_ct_hierarchy_delete_log (
        pk,
        gmdn_ct_hierarchy_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gmdn_ct_hierarchy_delete_log_pk.nextval,
               :old.gmdn_ct_hierarchy_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gmdn_ct_hierarchy_deleted enable;

