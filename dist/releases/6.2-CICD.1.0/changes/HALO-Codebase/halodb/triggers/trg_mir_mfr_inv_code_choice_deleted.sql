-- liquibase formatted sql
-- changeset HALODB:1764329848313 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_mfr_inv_code_choice_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_mfr_inv_code_choice_deleted.sql:null:318b865d7352979678ff5ecd45eba160d0d3136d:create

create or replace editionable trigger halodb.trg_mir_mfr_inv_code_choice_deleted before
    delete on halodb.mir_mfr_inv_code_choice
    for each row
begin
    insert into mir_mfr_inv_code_choice_delete_log (
        pk,
        mir_mfr_inv_code_choice_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mir_mfr_inv_code_choice_delete_log_pk.nextval,
               :old.mir_mfr_inv_code_choice_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mir_mfr_inv_code_choice_deleted enable;

