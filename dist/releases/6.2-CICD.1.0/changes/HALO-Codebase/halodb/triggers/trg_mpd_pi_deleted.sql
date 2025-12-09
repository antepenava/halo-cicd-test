-- liquibase formatted sql
-- changeset HALODB:1764329872855 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_pi_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_pi_deleted.sql:null:2beedd6fac899e449291204f292d9939ec63aad6:create

create or replace editionable trigger halodb.trg_mpd_pi_deleted before
    delete on halodb.mpd_pi
    for each row
begin
    insert into mpd_pi_delete_log (
        pk,
        mpd_pi_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_pi_delete_log_pk.nextval,
               :old.mpd_pi_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_pi_deleted enable;

