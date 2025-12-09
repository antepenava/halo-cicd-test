-- liquibase formatted sql
-- changeset HALODB:1764329872943 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_pi_inspecific_term_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_pi_inspecific_term_deleted.sql:null:685552286d66221ed51388ddc3ead6ee2fec4806:create

create or replace editionable trigger halodb.trg_mpd_pi_inspecific_term_deleted before
    delete on halodb.mpd_pi_inspecific_term
    for each row
begin
    insert into mpd_pi_inspecific_term_delete_log (
        pk,
        mpd_pi_inspecific_term_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_pi_inspecific_term_delete_log_pk.nextval,
               :old.mpd_pi_inspecific_term_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_pi_inspecific_term_deleted enable;

