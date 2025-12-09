-- liquibase formatted sql
-- changeset HALODB:1764329874326 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_sci_ing_grp_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_sci_ing_grp_deleted.sql:null:388ee146366144abc370e7ea70fcd72582f1b2a8:create

create or replace editionable trigger halodb.trg_mpd_sci_ing_grp_deleted before
    delete on halodb.mpd_sci_ing_grp
    for each row
begin
    insert into mpd_sci_ing_grp_delete_log (
        pk,
        mpd_sci_ing_grp_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_sci_ing_grp_delete_log_pk.nextval,
               :old.mpd_sci_ing_grp_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_sci_ing_grp_deleted enable;

