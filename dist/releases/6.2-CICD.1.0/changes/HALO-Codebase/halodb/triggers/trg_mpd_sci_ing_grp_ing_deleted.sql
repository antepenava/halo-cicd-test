-- liquibase formatted sql
-- changeset HALODB:1764329874559 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_sci_ing_grp_ing_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_sci_ing_grp_ing_deleted.sql:null:3acd0809f690b45c159bf8e8509ed1f3964ac12b:create

create or replace editionable trigger halodb.trg_mpd_sci_ing_grp_ing_deleted before
    delete on halodb.mpd_sci_ing_grp_ing
    for each row
begin
    insert into mpd_sci_ing_grp_ing_delete_log (
        pk,
        mpd_sci_ing_grp_ing_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_sci_ing_grp_ing_delete_log_pk.nextval,
               :old.mpd_sci_ing_grp_ing_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_sci_ing_grp_ing_deleted enable;

