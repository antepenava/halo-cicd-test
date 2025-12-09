-- liquibase formatted sql
-- changeset HALODB:1764329750437 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_e2bfda_b_4_k_20_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_e2bfda_b_4_k_20_deleted.sql:null:e21aeee30814564dc99e43cd927b773561c1aeb4:create

create or replace editionable trigger halodb.trg_gom_e2bfda_b_4_k_20_deleted before
    delete on halodb.gom_e2bfda_b_4_k_20
    for each row
begin
    insert into gom_e2bfda_b_4_k_20_delete_log (
        pk,
        gom_e2bfda_b_4_k_20_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_e2bfda_b_4_k_20_delete_log_pk.nextval,
               :old.id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_e2bfda_b_4_k_20_deleted enable;

