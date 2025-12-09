-- liquibase formatted sql
-- changeset HALODB:1764329875992 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_st_pharm_form_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_st_pharm_form_deleted.sql:null:f08c6adf9978f5d7c7e45c9f8cbc63eb8802afc4:create

create or replace editionable trigger halodb.trg_mpd_st_pharm_form_deleted before
    delete on halodb.mpd_st_pharm_form
    for each row
begin
    insert into mpd_st_pharm_form_delete_log (
        pk,
        mpd_st_pharm_form_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_st_pharm_form_delete_log_pk.nextval,
               :old.mpd_st_pharm_form_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_st_pharm_form_deleted enable;

